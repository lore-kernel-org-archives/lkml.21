Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546820;
	b=YjcaxXOO66j3wmuC1h7BuqitT6u5JSdGDerTIuirPNBsdH0rbOj0mbvDgFuSv6raoYji
	 VpHywW20BfPKApbURCc89HCQ7j8AqTilqsKtqD+r/WaGANnRDsEbdd2cZZJC5LUjIOTP+
	 B34K7/mK07azSnsEuORIxBd3OiP8fwZn8o3yXrStN+qQbVf//m3TeqjSV+kgBLxhphT47
	 iq/qn9lCcdO14jDJZcSwCyOzY/OrEpNXlH3XMgn2mVLZLzBdvOJ18OD2IpDhMall9ftT2
	 iOpscsvrYmfcfeXqPzmR4aY8UJXiuoe9g8PhmfU+K/ijsa4ihaEnAPeQeCS2W+aBYBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546820;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=hQEWRKlDWe3mlWfOHNC8OmyTv8fV7MOU3qcAAxfCZjU=;
	b=BnV9I+PcTON36Qwh/13Xjiswejr3wYTcsVjn5cnsOqPurPwgKK5QBPGLuH4gdKCBrlWF
	 tJGZ8NMriLU+xF6U/uw0AbofVnHhJwyRrsIMf/STR6hxx5ve96AIO71GOFHO3bI9Usgvv
	 p4uUrbD4Owm11JCnVypiyz0wzqatDfePRvQ6jclb1EEPpeyBVdHzNPtJuxrLrH8jLScCc
	 jHGnB5giQK7+zqMr8g3UK3JPMIlM7yFV+6InHnECOLfjvoJXO1vKGozpXqJ/yhqYP7OYX
	 02ArPLuebWRi9bInbpOOFstoM57fiW9H+motG8eUSj9w0LufJ8tMsoXbpaSbNL4OWzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=RYkqgqsE;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B712606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B712606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=RYkqgqsE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=hQEWRKlDWe3mlWfOHNC8OmyTv8fV7MOU3qcAAxfCZjU=;
  b=RYkqgqsEiOZisCLB73co4hOpAuAdxxKgOLB7PyN/KyoZIJ/X/i6gepGN
   CovZBH3w1u2G6M3swhelUPPbOM6xkqBirg4rF8WDHXOO8Tb249asGImdP
   Ph67Nql5XQTds1zd6fJkJ7N/NPPjDBTGNBYDcip+vttjPj2PjS9VeX1TZ
   8=;
X-CSE-ConnectionGUID: nNqID5GPQJOTNozLHF2DOA==
X-CSE-MsgGUID: v7Ewq522QiOf1Go7iklIMA==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="312174859"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 13:20:16 +0100
Date: Tue, 29 Dec 2026 13:20:16 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
cc: linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/net/wireless/intel/iwlwifi/pcie/rx.c:172:1-20:
 iwl_pcie_rxq_inc_wr_ptr() asserts &rxq->lock is held but lacks
 __must_hold(&rxq->lock) or __must_hold_shared(&rxq->lock) (fwd)
Message-ID: <514620a7-471f-330-1e90-83f0662ee51d@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold allows clang to check the callers.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 13:09:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/net/wireless/intel/iwlwifi/pcie/rx.c:172:1-20:
    iwl_pcie_rxq_inc_wr_ptr() asserts &rxq->lock is held but lacks
    __must_hold(&rxq->lock) or __must_hold_shared(&rxq->lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Miri Korenblit <miriam.rachel.korenblit@intel.com>

Hi Miri,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: fb15d5e1141511f93fc730fd8c721c501c2b420c wifi: iwlwifi: Revert "wifi: iwlwifi: pcie: move generation specific files to a folder"
date:   3 months ago
:::::: branch date: 18 hours ago
:::::: commit date: 3 months ago
config: x86_64-randconfig-2102-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229130716.pzuD5ntI-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fb15d5e11415 ("wifi: iwlwifi: Revert "wifi: iwlwifi: pcie: move generation specific files to a folder"")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229130716.pzuD5ntI-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/net/wireless/intel/iwlwifi/pcie/rx.c:172:1-20: iwl_pcie_rxq_inc_wr_ptr() asserts &rxq->lock is held but lacks __must_hold(&rxq->lock) or __must_hold_shared(&rxq->lock)
>> drivers/net/wireless/intel/iwlwifi/pcie/rx.c:621:1-20: iwl_pcie_rx_allocator_get() asserts &rxq->lock is held but lacks __must_hold(&rxq->lock) or __must_hold_shared(&rxq->lock)
>> drivers/net/wireless/intel/iwlwifi/pcie/rx.c:990:1-20: iwl_pcie_rx_init_rxb_lists() asserts &rxq->lock is held but lacks __must_hold(&rxq->lock) or __must_hold_shared(&rxq->lock); check prototype
>> drivers/net/wireless/intel/iwlwifi/pcie/rx.c:1726:1-20: iwl_pcie_int_cause_non_ict() asserts &IWL_TRANS_GET_PCIE_TRANS(trans)->irq_lock is held but lacks __must_hold(&IWL_TRANS_GET_PCIE_TRANS(trans)->irq_lock) or __must_hold_shared(&IWL_TRANS_GET_PCIE_TRANS(trans)->irq_lock)

vim +172 drivers/net/wireless/intel/iwlwifi/pcie/rx.c

9805c4460ae37aa drivers/net/wireless/iwlwifi/pcie/rx.c           Emmanuel Grumbach 2012-11-14  163
990aa6d7b28d26b drivers/net/wireless/iwlwifi/pcie/rx.c           Emmanuel Grumbach 2012-11-14  164  /*
990aa6d7b28d26b drivers/net/wireless/iwlwifi/pcie/rx.c           Emmanuel Grumbach 2012-11-14  165   * iwl_pcie_rxq_inc_wr_ptr - Update the write pointer for the RX queue
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  166   */
7848505416be4e9 drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Sara Sharon       2015-12-14  167  static void iwl_pcie_rxq_inc_wr_ptr(struct iwl_trans *trans,
7848505416be4e9 drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Sara Sharon       2015-12-14  168  				    struct iwl_rxq *rxq)
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  169  {
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  170  	u32 reg;
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  171
5d63f926d119ff2 drivers/net/wireless/iwlwifi/pcie/rx.c           Johannes Berg     2014-02-27 @172  	lockdep_assert_held(&rxq->lock);
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  173
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  174  	/*
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  175  	 * explicitly wake up the NIC if:
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  176  	 * 1. shadow registers aren't enabled
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  177  	 * 2. there is a chance that the NIC is asleep
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  178  	 */
264e744fec0171f drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Johannes Berg     2025-05-08  179  	if (!trans->mac_cfg->base->shadow_reg_enable &&
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  180  	    test_bit(STATUS_TPOWER_PMI, &trans->status)) {
1042db2af183b96 drivers/net/wireless/iwlwifi/iwl-trans-pcie-rx.c Emmanuel Grumbach 2012-01-03  181  		reg = iwl_read32(trans, CSR_UCODE_DRV_GP1);
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  182
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  183  		if (reg & CSR_UCODE_DRV_GP1_BIT_MAC_SLEEP) {
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  184  			IWL_DEBUG_INFO(trans, "Rx queue requesting wakeup, GP1 = 0x%x\n",
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  185  				       reg);
1042db2af183b96 drivers/net/wireless/iwlwifi/iwl-trans-pcie-rx.c Emmanuel Grumbach 2012-01-03  186  			iwl_set_bit(trans, CSR_GP_CNTRL,
6dece0e99faa2ae drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Luca Coelho       2019-10-10  187  				    CSR_GP_CNTRL_REG_FLAG_MAC_ACCESS_REQ);
5d63f926d119ff2 drivers/net/wireless/iwlwifi/pcie/rx.c           Johannes Berg     2014-02-27  188  			rxq->need_update = true;
5d63f926d119ff2 drivers/net/wireless/iwlwifi/pcie/rx.c           Johannes Berg     2014-02-27  189  			return;
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  190  		}
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  191  	}
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  192
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  193  	rxq->write_actual = round_down(rxq->write, 8);
c96a36491003d7a drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Johannes Berg     2025-05-08  194  	if (!trans->mac_cfg->mq_rx_supported)
fba58d376910638 drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Matti Gottlieb    2022-02-04  195  		iwl_write32(trans, FH_RSCSR_CHNL0_WPTR, rxq->write_actual);
c96a36491003d7a drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Johannes Berg     2025-05-08  196  	else if (trans->mac_cfg->device_family >= IWL_DEVICE_FAMILY_BZ)
fba58d376910638 drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Matti Gottlieb    2022-02-04  197  		iwl_write32(trans, HBUS_TARG_WRPTR, rxq->write_actual |
fba58d376910638 drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Matti Gottlieb    2022-02-04  198  			    HBUS_TARG_WRPTR_RX_Q(rxq->id));
fba58d376910638 drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Matti Gottlieb    2022-02-04  199  	else
1554ed20882798b drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Sara Sharon       2016-04-17  200  		iwl_write32(trans, RFH_Q_FRBDCB_WIDX_TRG(rxq->id),
96a6497bc3ed1c1 drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Sara Sharon       2015-12-23  201  			    rxq->write_actual);
5d63f926d119ff2 drivers/net/wireless/iwlwifi/pcie/rx.c           Johannes Berg     2014-02-27  202  }
5d63f926d119ff2 drivers/net/wireless/iwlwifi/pcie/rx.c           Johannes Berg     2014-02-27  203

:::::: The code at line 172 was first introduced by commit
:::::: 5d63f926d119ff2394514ade4d489566a575f897 iwlwifi: pcie: clarify RX queue need_update handling and locking

:::::: TO: Johannes Berg <johannes.berg@intel.com>
:::::: CC: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
