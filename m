Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356341;
	b=yw//tpdcoG+gvlMrSjrWO0MWCiQYdPvNi3FkINz3kYbYXRysNkVX5/9NTT3RaClC04K1
	 x7W5+rISYRv8WfyeU63GkTdEkdI7J2nqbawWb6Ef3lf9vd5cgITwkDCqC/vDn4B8ipbFj
	 Q0WiAd61j9eZoaHIYnXjvQnz9kEE2xPUtrNCd8x3ccxyrzAlglmfJqltna+5WiyNtDhz6
	 NySbNkQOzq7ezx2Qq4n1tzTbNYDsSPwIenn89QLUHU4DKbucxSUv+/brqeNUHuhbFpZT2
	 oDvWzuK0n00Rz0pmVY2PgoggKk+wrUKLWvz7BvBmZ0tPofEZp/mZm+4flJtpDLAJQBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356341;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=dMIqxuj0aD3Uwixf1bUF9trkzaFgkVIxYrpD26bGTHc=;
	b=2H8tc7w8nCkOH0/0hDQKdrA2PNyO3/Wn8LYtIRX0n7pUXphxu9flTRye8fGsTdyNxurH
	 sEAzdbbL2y2ymaNCneayU/OB9Jdp58IPQ/gqtB8NCKuxr7TZcAKh03O02+rk0sKn86+Y8
	 Q1zWXcfEh0A+XqwZW1Wn0ji6yUmdwd2TTPE0ooW+r5YqncJR+sNVTm7e3Lh9CJ7+5fACn
	 pjUoCaemv//6r65e4NlAmNE9TT23e32CEZRsvAdw0rSrdFdMczyKa+NVV/SkOG7QcgdLO
	 6fSOo5SlvbcwC0oY/scbCClxZIIBU2067JgJELwu/PazRPZLvIO5u67F1qmJFJpf0CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DImIRTP+;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762DB60A261A
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 762DB60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DImIRTP+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797356340; x=1828892340;
  h=date:from:to:cc:subject:message-id;
  bh=dMIqxuj0aD3Uwixf1bUF9trkzaFgkVIxYrpD26bGTHc=;
  b=DImIRTP+qpi72+lE7pxwVEwh0LmbVBzh6d8rj6bixt0C9OruOqIi8Fd3
   T6KWF/AnQMV+MdvPhaaplHGN9lUKRxyb5ZV5WqLeH8X9WYBS7kaZvjQRw
   L9xNZ+o5WbWsPSQtjGXDsGiWwvd2TXiV+WO1FS+6mDeFNuor4sGwKPvMU
   5/k+vFjfkClNiOnpLK3WDkuJY4Ge1MzC0lYXIKH/cFQ6a+/d6setbWpLk
   jRgVTY3mDOOS76C/3Yjg8XJvlKzyJ01vjeM0Z3PvAQMYmZEWcWZutSb7l
   bcptFBI0ru2IgQc3Y20a9xomui0V6J0//q4zc2DlsDM8M/eegLm38syfZ
   g==;
X-CSE-ConnectionGUID: ism4GgQ/SReeaM6h6t6omA==
X-CSE-MsgGUID: 2K02gsYVQ/GzirRXt348Rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6355390"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6355390"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 09:38:59 -0800
X-CSE-ConnectionGUID: r2Ws44I6StOmQfn2U0lyiw==
X-CSE-MsgGUID: R15wTbenQyegFLt0Mh4P1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17556449"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 15 Dec 2026 09:38:58 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdWUJ-000000003Mj-0e13;
	Tue, 15 Dec 2026 17:38:55 +0000
Date: Tue, 15 Dec 2026 18:38:36 +0100
From: kernel test robot <lkp@intel.com>
To: Keith Busch <kbusch@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 x86@kernel.org, Thomas Gleixner <tglx@kernel.org>
Subject: [tip:irq/msi 2/6] ERROR: modpost: vmlinux: local symbol
 'disable_irq_noflush' was exported
Message-ID: <20261215183127.63T04MIX-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq/msi
head:   fd2c105d0347f2f06959123106160d25929a9289
commit: ed1f25c00cf94252e7d9770fd2aec410a1c038d8 [2/6] genirq: Add disable_irq_noflush()
config: loongarch-randconfig-2002-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215183127.63T04MIX-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215183127.63T04MIX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215183127.63T04MIX-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: vmlinux: local symbol 'rt_mutex_base_init' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_lock_nested' was exported
ERROR: modpost: vmlinux: local symbol '_rt_mutex_lock_nest_lock' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_lock_interruptible' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_lock_killable' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_trylock' was exported
ERROR: modpost: vmlinux: local symbol 'rt_mutex_unlock' was exported
ERROR: modpost: vmlinux: local symbol '__rt_mutex_init' was exported
ERROR: modpost: vmlinux: local symbol '__raw_spin_lock_init' was exported
ERROR: modpost: vmlinux: local symbol '__rwlock_init' was exported
ERROR: modpost: vmlinux: local symbol 'freq_qos_add_request' was exported
ERROR: modpost: vmlinux: local symbol 'freq_qos_update_request' was exported
ERROR: modpost: vmlinux: local symbol 'freq_qos_remove_request' was exported
ERROR: modpost: vmlinux: local symbol 'freq_qos_add_notifier' was exported
ERROR: modpost: vmlinux: local symbol 'freq_qos_remove_notifier' was exported
ERROR: modpost: vmlinux: local symbol 'lock_system_sleep' was exported
ERROR: modpost: vmlinux: local symbol 'unlock_system_sleep' was exported
ERROR: modpost: vmlinux: local symbol 'ksys_sync_helper' was exported
ERROR: modpost: vmlinux: local symbol 'register_pm_notifier' was exported
ERROR: modpost: vmlinux: local symbol 'unregister_pm_notifier' was exported
ERROR: modpost: vmlinux: local symbol 'pm_report_hw_sleep_time' was exported
ERROR: modpost: vmlinux: local symbol 'pm_report_max_hw_sleep' was exported
ERROR: modpost: vmlinux: local symbol 'pm_wq' was exported
ERROR: modpost: vmlinux: local symbol 'pm_vt_switch_required' was exported
ERROR: modpost: vmlinux: local symbol 'pm_vt_switch_unregister' was exported
ERROR: modpost: vmlinux: local symbol 'pm_suspend_target_state' was exported
ERROR: modpost: vmlinux: local symbol 'pm_suspend_global_flags' was exported
ERROR: modpost: vmlinux: local symbol 'pm_suspend_default_s2idle' was exported
ERROR: modpost: vmlinux: local symbol 's2idle_wake' was exported
ERROR: modpost: vmlinux: local symbol 'suspend_set_ops' was exported
ERROR: modpost: vmlinux: local symbol 'suspend_valid_only_mem' was exported
ERROR: modpost: vmlinux: local symbol 'pm_suspend' was exported
ERROR: modpost: vmlinux: local symbol 'pm_hibernation_mode_is_suspend' was exported
ERROR: modpost: vmlinux: local symbol 'hibernation_set_ops' was exported
ERROR: modpost: vmlinux: local symbol 'system_entering_hibernation' was exported
ERROR: modpost: vmlinux: local symbol 'hibernate_quiet_exec' was exported
ERROR: modpost: vmlinux: local symbol 'console_printk' was exported
ERROR: modpost: vmlinux: local symbol 'ignore_console_lock_warning' was exported
ERROR: modpost: vmlinux: local symbol '__tracepoint_console' was exported
ERROR: modpost: vmlinux: local symbol '__traceiter_console' was exported
ERROR: modpost: vmlinux: local symbol '__SCK__tp_func_console' was exported
ERROR: modpost: vmlinux: local symbol 'oops_in_progress' was exported
ERROR: modpost: vmlinux: local symbol 'console_list' was exported
ERROR: modpost: vmlinux: local symbol 'lockdep_assert_console_list_lock_held' was exported
ERROR: modpost: vmlinux: local symbol 'console_srcu_read_lock_is_held' was exported
ERROR: modpost: vmlinux: local symbol 'console_list_lock' was exported
ERROR: modpost: vmlinux: local symbol 'console_list_unlock' was exported
ERROR: modpost: vmlinux: local symbol 'console_srcu_read_lock' was exported
ERROR: modpost: vmlinux: local symbol 'console_srcu_read_unlock' was exported
ERROR: modpost: vmlinux: local symbol 'console_set_on_cmdline' was exported
ERROR: modpost: vmlinux: local symbol 'vprintk_emit' was exported
ERROR: modpost: vmlinux: local symbol 'vprintk_default' was exported
ERROR: modpost: vmlinux: local symbol '_printk' was exported
ERROR: modpost: vmlinux: local symbol 'match_devname_and_update_preferred_console' was exported
ERROR: modpost: vmlinux: local symbol 'console_suspend_enabled' was exported
ERROR: modpost: vmlinux: local symbol 'console_verbose' was exported
ERROR: modpost: vmlinux: local symbol 'console_lock' was exported
ERROR: modpost: vmlinux: local symbol 'console_trylock' was exported
ERROR: modpost: vmlinux: local symbol 'is_console_locked' was exported
ERROR: modpost: vmlinux: local symbol 'console_unlock' was exported
ERROR: modpost: vmlinux: local symbol 'console_suspend' was exported
ERROR: modpost: vmlinux: local symbol 'console_resume' was exported
ERROR: modpost: vmlinux: local symbol 'register_console' was exported
ERROR: modpost: vmlinux: local symbol 'unregister_console' was exported
ERROR: modpost: vmlinux: local symbol 'console_force_preferred_locked' was exported
ERROR: modpost: vmlinux: local symbol '__printk_ratelimit' was exported
ERROR: modpost: vmlinux: local symbol 'printk_timed_ratelimit' was exported
ERROR: modpost: vmlinux: local symbol 'kmsg_dump_register' was exported
ERROR: modpost: vmlinux: local symbol 'kmsg_dump_unregister' was exported
ERROR: modpost: vmlinux: local symbol 'kmsg_dump_reason_str' was exported
ERROR: modpost: vmlinux: local symbol 'kmsg_dump_get_line' was exported
ERROR: modpost: vmlinux: local symbol 'kmsg_dump_get_buffer' was exported
ERROR: modpost: vmlinux: local symbol 'kmsg_dump_rewind' was exported
ERROR: modpost: vmlinux: local symbol 'vprintk' was exported
ERROR: modpost: vmlinux: local symbol 'nbcon_can_proceed' was exported
ERROR: modpost: vmlinux: local symbol 'nbcon_enter_unsafe' was exported
ERROR: modpost: vmlinux: local symbol 'nbcon_exit_unsafe' was exported
ERROR: modpost: vmlinux: local symbol 'nbcon_reacquire_nobuf' was exported
ERROR: modpost: vmlinux: local symbol 'nbcon_device_try_acquire' was exported
ERROR: modpost: vmlinux: local symbol 'nbcon_device_release' was exported
ERROR: modpost: vmlinux: local symbol 'nbcon_write_context_is_braille' was exported
ERROR: modpost: vmlinux: local symbol 'prb_reserve' was exported
ERROR: modpost: vmlinux: local symbol 'prb_commit' was exported
ERROR: modpost: vmlinux: local symbol 'prb_read_valid' was exported
ERROR: modpost: vmlinux: local symbol 'prb_init' was exported
ERROR: modpost: vmlinux: local symbol 'irq_get_nr_irqs' was exported
ERROR: modpost: vmlinux: local symbol 'generic_handle_irq' was exported
ERROR: modpost: vmlinux: local symbol 'generic_handle_irq_safe' was exported
ERROR: modpost: vmlinux: local symbol 'generic_handle_domain_irq' was exported
ERROR: modpost: vmlinux: local symbol 'generic_handle_domain_irq_safe' was exported
ERROR: modpost: vmlinux: local symbol 'generic_handle_demux_domain_irq' was exported
ERROR: modpost: vmlinux: local symbol 'irq_free_descs' was exported
ERROR: modpost: vmlinux: local symbol '__irq_alloc_descs' was exported
ERROR: modpost: vmlinux: local symbol '__irq_set_lockdep_class' was exported
ERROR: modpost: vmlinux: local symbol 'handle_bad_irq' was exported
ERROR: modpost: vmlinux: local symbol 'no_action' was exported
ERROR: modpost: vmlinux: local symbol 'synchronize_hardirq' was exported
ERROR: modpost: vmlinux: local symbol 'synchronize_irq' was exported
ERROR: modpost: vmlinux: local symbol 'irq_set_vcpu_affinity' was exported
ERROR: modpost: vmlinux: local symbol 'disable_irq_nosync' was exported
>> ERROR: modpost: vmlinux: local symbol 'disable_irq_noflush' was exported
ERROR: modpost: vmlinux: local symbol 'disable_irq' was exported
ERROR: modpost: vmlinux: local symbol 'disable_hardirq' was exported
ERROR: modpost: vmlinux: local symbol 'enable_irq' was exported
ERROR: modpost: vmlinux: local symbol 'irq_set_irq_wake' was exported
ERROR: modpost: vmlinux: local symbol 'irq_wake_thread' was exported
ERROR: modpost: vmlinux: local symbol 'free_irq' was exported
ERROR: modpost: vmlinux: local symbol 'request_threaded_irq' was exported
ERROR: modpost: vmlinux: local symbol 'request_any_context_irq' was exported
ERROR: modpost: vmlinux: local symbol 'enable_percpu_irq' was exported
ERROR: modpost: vmlinux: local symbol 'irq_percpu_is_enabled' was exported
ERROR: modpost: vmlinux: local symbol 'disable_percpu_irq' was exported
ERROR: modpost: vmlinux: local symbol 'free_percpu_irq' was exported
ERROR: modpost: vmlinux: local symbol 'request_percpu_irq_affinity' was exported
ERROR: modpost: vmlinux: local symbol 'irq_get_irqchip_state' was exported
ERROR: modpost: vmlinux: local symbol 'irq_set_irqchip_state' was exported
ERROR: modpost: vmlinux: local symbol 'irq_has_action' was exported
ERROR: modpost: vmlinux: local symbol 'irq_check_status_bit' was exported
ERROR: modpost: vmlinux: local symbol 'irq_set_chip' was exported
ERROR: modpost: vmlinux: local symbol 'irq_set_irq_type' was exported
ERROR: modpost: vmlinux: local symbol 'irq_set_handler_data' was exported
ERROR: modpost: vmlinux: local symbol 'irq_set_chip_data' was exported
ERROR: modpost: vmlinux: local symbol 'irq_get_irq_data' was exported
ERROR: modpost: vmlinux: local symbol 'handle_nested_irq' was exported
ERROR: modpost: vmlinux: local symbol 'handle_simple_irq' was exported
ERROR: modpost: vmlinux: local symbol 'handle_untracked_irq' was exported
ERROR: modpost: vmlinux: local symbol 'handle_level_irq' was exported
ERROR: modpost: vmlinux: local symbol 'handle_fasteoi_irq' was exported
ERROR: modpost: vmlinux: local symbol 'handle_fasteoi_nmi' was exported
ERROR: modpost: vmlinux: local symbol 'handle_edge_irq' was exported
ERROR: modpost: vmlinux: local symbol '__irq_set_handler' was exported
ERROR: modpost: vmlinux: local symbol 'irq_set_chained_handler_and_data' was exported
ERROR: modpost: vmlinux: local symbol 'irq_set_chip_and_handler_name' was exported
ERROR: modpost: vmlinux: local symbol 'irq_modify_status' was exported
ERROR: modpost: vmlinux: local symbol 'handle_fasteoi_ack_irq' was exported
ERROR: modpost: vmlinux: local symbol 'handle_fasteoi_mask_irq' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_set_parent_state' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_get_parent_state' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_shutdown_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_startup_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_enable_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_disable_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_ack_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_mask_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_mask_ack_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_unmask_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_eoi_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_set_affinity_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_set_type_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_retrigger_hierarchy' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_set_vcpu_affinity_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_set_wake_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_request_resources_parent' was exported
ERROR: modpost: vmlinux: local symbol 'irq_chip_release_resources_parent' was exported
ERROR: modpost: vmlinux: local symbol 'dummy_irq_chip' was exported
ERROR: modpost: vmlinux: local symbol 'devm_request_threaded_irq' was exported
ERROR: modpost: vmlinux: local symbol 'devm_request_any_context_irq' was exported
ERROR: modpost: vmlinux: local symbol 'devm_free_irq' was exported
ERROR: modpost: vmlinux: local symbol '__devm_irq_alloc_descs' was exported
ERROR: modpost: vmlinux: local symbol 'devm_irq_alloc_generic_chip' was exported
ERROR: modpost: vmlinux: local symbol 'devm_irq_setup_generic_chip' was exported
ERROR: modpost: vmlinux: local symbol 'devm_irq_domain_instantiate' was exported
ERROR: modpost: vmlinux: local symbol 'irq_gc_noop' was exported
ERROR: modpost: vmlinux: local symbol 'irq_gc_mask_disable_reg' was exported
ERROR: modpost: vmlinux: local symbol 'irq_gc_mask_set_bit' was exported
ERROR: modpost: vmlinux: local symbol 'irq_gc_mask_clr_bit' was exported
ERROR: modpost: vmlinux: local symbol 'irq_gc_unmask_enable_reg' was exported
ERROR: modpost: vmlinux: local symbol 'irq_gc_ack_set_bit' was exported
ERROR: modpost: vmlinux: local symbol 'irq_gc_mask_disable_and_ack_set' was exported
ERROR: modpost: vmlinux: local symbol 'irq_gc_set_wake' was exported
ERROR: modpost: vmlinux: local symbol 'irq_alloc_generic_chip' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_alloc_generic_chips' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_remove_generic_chips' was exported
ERROR: modpost: vmlinux: local symbol '__irq_alloc_domain_generic_chips' was exported
ERROR: modpost: vmlinux: local symbol 'irq_get_domain_generic_chip' was exported
ERROR: modpost: vmlinux: local symbol 'irq_generic_chip_ops' was exported
ERROR: modpost: vmlinux: local symbol 'irq_setup_generic_chip' was exported
ERROR: modpost: vmlinux: local symbol 'irq_setup_alt_chip' was exported
ERROR: modpost: vmlinux: local symbol 'irq_remove_generic_chip' was exported
ERROR: modpost: vmlinux: local symbol 'probe_irq_on' was exported
ERROR: modpost: vmlinux: local symbol 'probe_irq_mask' was exported
ERROR: modpost: vmlinux: local symbol 'probe_irq_off' was exported
ERROR: modpost: vmlinux: local symbol 'irqchip_fwnode_ops' was exported
ERROR: modpost: vmlinux: local symbol '__irq_domain_alloc_fwnode' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_free_fwnode' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_instantiate' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_remove' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_update_bus_token' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_create_simple' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_create_legacy' was exported
ERROR: modpost: vmlinux: local symbol 'irq_find_matching_fwspec' was exported
ERROR: modpost: vmlinux: local symbol 'irq_set_default_domain' was exported
ERROR: modpost: vmlinux: local symbol 'irq_get_default_domain' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_associate' was exported
ERROR: modpost: vmlinux: local symbol 'irq_domain_associate_many' was exported
ERROR: modpost: vmlinux: local symbol 'irq_create_mapping_affinity' was exported
ERROR: modpost: vmlinux: local symbol 'of_phandle_args_to_fwspec' was exported
ERROR: modpost: vmlinux: local symbol 'irq_create_fwspec_mapping' was exported
ERROR: modpost: vmlinux: local symbol 'irq_create_of_mapping' was exported
ERROR: modpost: vmlinux: local symbol 'irq_dispose_mapping' was exported
ERROR: modpost: vmlinux: local symbol '__irq_resolve_mapping' was exported

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
