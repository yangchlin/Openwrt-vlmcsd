'use strict';
'require form';
'require view';

return view.extend({
	render: function() {
		var m, s, o;

		m = new form.Map('vlmcsd', _('KMS 服务器'),
			_('vlmcsd 是一个 KMS 模拟器，用于激活 Windows / Office。'));

		s = m.section(form.NamedSection, 'config', 'vlmcsd', _('设置'));
		s.anonymous = true;

		o = s.option(form.Flag, 'enabled', _('启用'),
			_('开机自动启动 vlmcsd 服务'));
		o.default = '1';
		o.rmempty = false;

		o = s.option(form.Value, 'port', _('监听端口'),
			_('KMS 服务端口，默认 1688'));
		o.default = '1688';
		o.datatype = 'port';
		o.placeholder = '1688';

		o = s.option(form.Flag, 'verbose', _('详细日志'),
			_('记录更多日志，便于排查问题'));
		o.default = '0';

		o = s.option(form.Value, 'listen', _('监听地址'),
			_('留空监听所有地址（0.0.0.0）'));
		o.datatype = 'ipaddr';
		o.placeholder = '0.0.0.0';

		return m.render();
	}
});
