Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798613841;
	b=JqtlsEgdNg5gzafv5/d1rTOSNK7dSNTNrWwi2DTGWGkczHs3lGSBLtkyvx7sU0otD8uc
	 b+XPpT0fNVKNvxhfWE+HgS9DX8OBWNxwCb762/8NJd6NFzm2E9c1ny3Fm397x1gk15x0+
	 zqFP8MEmWjf6Yvch/4cSKzNEyLJLs6yc4M1566YKnn1uso4qpdyFcO0BsomJza6A21GdT
	 lGVA5mY7RL5YviPXY+SduySr3qP4203Txfauo331u6K0nBUsDFbxQSb2h9oOI8Ci1VBu+
	 olaHGb7SjyVAkUwjeEbT24Ou3EBIRhRFXr7p0tde9YvzFl/LwV2ymfKu+XxrzLUemIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zyo8Uvl70VnZNmR2YsQ9M6GPNkURdagrhTelYspcjt4=;
	b=mAiezUODIzUtbbYaFfg2tEeMX6yhVTXtZhPdMVZc+3cG+/UHH54KCIAtAJZiVl2M4aX7
	 yw1dFRnNlDOH3ox9AyC+BmZnBgeVl6QVSDa+IXw14iuYEWvSbagvUzZLcQke0I19CVG7X
	 JAwqSnUp72Rb/SE6jEcXXPkcYcrx5IYaTwIH+a+xIkohjAHhBADb4yeOY87a8h6boIjNs
	 3CdB+gcZM7XVR7uxaR3nHiBW1UAjBsKn0MC1IVt+L04lDOM/TJ+SuBDc3Z4mqlp/zsP1B
	 fcw2bd1cFBL8vGfViu1lpq1LkGHxR3C6r5qPHtlZxVI3QWKoyKDIgCzL1KGCA9DH7YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bENKN/z/";
	arc=fail smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2327606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2327606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bENKN/z/
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6de557d8be2so2616037a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:57:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798613839; cv=none;
        d=google.com; s=arc-20260327;
        b=JJWBiR2V2/XhMXRCvkiVy3nqt6oGwx87n9Fx3bwU+ieH2a3gB0kNLYgbTK/UQq2MpI
         SvMtlxDkbHAZFLB3wuovPIUSwzGen2sTFpAF8wFa1V8wKPQ3+8RcPoAkXFV1nMb8uYDC
         MJTIeiz9vnMc4I7+ZbAQ48ilAKSpgXh4bXrK/j3YRPl4OyhME4QMy9D6H7EEf/fGD2EM
         eTaDFx1PXgdzDZRD+iKm8CKCyUwN4t6woUl2joDA3DwyRFgLblHK1NlBWE7lRNDnHkUh
         oQMf5t+jrgSwK5SCtl+qBNajAtydztA43YceuuxMfFSgNyI6EC/Xr3rbTxrNTp3NeT0x
         VDbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=zyo8Uvl70VnZNmR2YsQ9M6GPNkURdagrhTelYspcjt4=;
        fh=7ZM3YlFPldDpH7t8q7gxqeVxONEBmEXa6y6puyA+kqQ=;
        b=AbnBz0saZD+4O+TdxIfEhZ5yGjlMt4pvko4P/aN15h2eCclpwIRWDQnbFx9Ez2QskV
         zf18to9qJrE7hTIjrLhl6Y+KfyaGQmEFm4QA0CfcOZIkZfR1Jdz0D/F36BnUiijO+3+0
         LB9AAUwM8TDz6uXWlonnbN/TzorUhsvNdhVn5PWw7+lDovZVn8mzowGyBczDUAgN/ruE
         WE8fmD8iLnGdU84cl42seFJ8Gbl/7MScv0leMGrD/EodG0R5X2Aj7CUq38QxAJNMVvpA
         U35vfl/y0dFc+hFIi/hhJzJdLtidOfEGEFG0xM8dVNBVEbMGC2C5aLsMTd9DY/OVUi3N
         mvlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613839; x=1799218639; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zyo8Uvl70VnZNmR2YsQ9M6GPNkURdagrhTelYspcjt4=;
        b=bENKN/z/iNc3SckURYFssIUQ/W7RAJr7HEHFR5SACArJVIeLvzcnIBpoN0HL3RPF3B
         BRBKcgP/vod3Y92OQI1BjW1A1uLk3hnFCnuMnXf2N/ka6uNRR7R3VImC1Mu3YvyLHEqJ
         RpYrfudWq8tyPr6YcmZHEGZEeCezA3IOWG0El+lHIY2Dh955tr2ZNMCNPytlrgdQsnKW
         VvdwdLBhpFxP+T0P0ajIc9eyB9blIOp8MmjRVNbhnoPU9UWwR/kIqrAk4796PVPpZDIO
         fpbg0WJ+Rybf1sOlf0e12FKBTmqtqXxaDPrrTqDuddg14mRxksPAZlywgfxA3Ry4I3c2
         ffRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613839; x=1799218639;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zyo8Uvl70VnZNmR2YsQ9M6GPNkURdagrhTelYspcjt4=;
        b=n/geTJ957zc4tGHV1TslfgaxWzEwyrZ7TtymMEkzGIN3q7PEdA9Ok0K1V9R2TAWGhm
         X3VvX+wfJuuOiLVcXO0iIVJsCr8Gsb7wA+2g5LuHD/6GGyUcdHLRG331NpusbX1kz0VG
         BK/oRdxrS/fWDUOdj22LFssmcmjewPTO6PY+HUSLsimhsYXXJOMiuxUx49BEqnW461ba
         PNw+ryyW1qYWPQhv0O7lNDXJVNJcEnDERme+lEiqiJ7AKYiJCc+0CUBYSzkikmEu5UZt
         vR27qi/jiOwWIdALZMfROfWtBZNnBpnfCAptcTAWvz5+/t/USsyLoaOHt3I8Hli110P5
         RQZA==
X-Forwarded-Encrypted: i=1; AL+hErE0GCPO2M2GKQ+zh7+1/8MefiADY6dZP7QnLCW8cBcNqUfqQddtXw4vF8Tv2uSdRw5CBfEueIO5fjQWl4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX0111ysRNeoH+gX7yGrfBYIh88dGpskKTK3oedKCAiXiEvKv6
	N6BowszdDLiLGnPDfq5rBQ12UczfrsBfEVUV0DDQuaIVgVORl1Vln1DX8/6rdJRz4EuXKd2a7lW
	4Z/iMMpjP4SG21NqCTUelBtpF9QKyWw8=
X-Gm-Gg: AZFdTZeUROJ5urAGTRcD3eIlTiIia5fT8hXlMs4N4C4aHLRhCkrhe7T8I20UkulUfUa
	OiqibT0n6QXz2/srRZazWm3Nu+oxlYt5IjAtUm0skwwqGub17V2WxKDNxbpWI94vZ2CWmYsJ7N9
	0L9HEb/AFl4bW2qA7RAifnrikLykln8WPqLseTi2/4CQRFBWYzUL00o2TbxAwJWkzMtDx0ossf2
	NoJbTu9FRbiZh1Z9DFrQDnHDpMT3fe6+f9g36TNuMDuw3K9x5Al/H/GLQVQp/Qm2Fdtr+k81eHp
	w5hqSrtiM+iibc7R9h2eyysyw/hfE7gMMI8G5/8VZJNdQfSz6cX0JnhFcqqimYQt0KpHTDoByxy
	sLqwiqVYprjFt6cvEJomoXoXMT4lUf23dYtNseo652EXG8WLnshdTyN0gNMuoSnRPo/HruOp9jW
	ssVis6Uehoo8j49Q==
X-Received: by 2002:a05:6402:13d5:b0:6d3:7a3:300a with SMTP id
 4fb4d7f45d1cf-6d307a330cbmr13681090a12.22.1798613838921; Tue, 29 Dec 2026
 22:57:18 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 00:57:17 -0600
From: Marco Sousa <marcomsousa@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
Date: Wed, 30 Dec 2026 00:57:17 -0600
X-Gm-Features: Aa3M54qMfIztvUCi0wMzXYGRDBDvxgw_P8Cx78vQd2oAGpOPcI_YkrATqjtJcUg
Message-ID: <CAHRsBfatWhVnznVyZAh3e9JkJ+P2d1R-TPUB3w9BCVd+5T_U0A@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled
 Root Ports
To: superm1@kernel.org
Cc: bhelgaas@google.com, westeri@kernel.org, lukas@wunner.de, tglx@kernel.org, 
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
	x86@kernel.org, linux-pci@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, SHD-ISAC@outlook.com, igotmysoul@gmail.com, 
	jcurzone@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Mario,

I tested [PATCH v3 0/3] (applied cleanly onto v7.3.6-arch1, exact
diffstat match, local pre-enum workaround disabled, with
pci_acpi.dyndbg=+p and thunderbolt.dyndbg=+p) on my ASUS Zenbook S 16
(UM5606WA, AMD Ryzen AI 9 HX 370 / Strix Point, BIOS UM5606WA.321,
0000:00:01.1 [1022:150a], FADT PCIEXP_WAK=0) with an HP Thunderbolt Dock
G4 (Goshen Ridge 8086:0b26 + igc 8086:5502).

Short result: the series DOES eliminate the D3 PME MSI Unsupported
Request error and stale RootSta.PMEStatus, but it does NOT fix
Bugzilla #222327 on this machine. 0000:00:01.1 still remains stuck in
D3cold on both cold boot and awake hotplug because ACPI GPE 0x1A never
fires when the USB4 PCIe tunnel activates. Please drop my Closes: tag
from Patch 3/3 (or keep Bug 222327 open).

1. Quirk active and DPC not granted by _OSC:

  [    1.729275] acpi PNP0A08:00: _OSC: platform does not support
[SHPCHotplug AER LTR DPC]
  [    1.729733] acpi PNP0A08:00: OS native features: SHPCHotplug-
PCIeHotplug+ PME+ AER- DPC- LTR-
  [    1.746056] pci 0000:00:01.1: Disabling PME IRQ in D3 for USB4
tunneled root port
  [    1.746100] pci 0000:00:01.2: Disabling PME IRQ in D3 for USB4
tunneled root port

2. Cold boot (dock connected, workaround disabled):

  [    6.324557] pcieport 0000:00:01.1: power state changed by ACPI to D3cold
  [    9.615009] xhci_hcd 0000:c6:00.3: power state changed by ACPI to D0
  [    9.616023] pcieport 0000:00:01.1: power state changed by ACPI to D0
  [    9.766017] pcieport 0000:00:01.1: power state changed by ACPI to D3cold
  [   10.683739] thunderbolt 0000:c6:00.5: 0:5 <-> 2:9 (PCI): activating
  [   10.684382] thunderbolt 0000:c6:00.5: PCIe Down path activation complete
  [   10.685034] thunderbolt 0000:c6:00.5: PCIe Up path activation complete

  State afterward (before touching lspci):
  - 0000:00:01.1: D3cold (suspended), wakeup_active_count=1
  - gpe1A: 1 (only the XHC3 wake at 9.615 s)
  - IRQ 33 (0000:00:01.1 PCIe PME, pciehp): 1
  - 0000:01:00.0 and enp96s0: ABSENT

3. Awake hotplug (unplug ~35 s, replug):

  [  168.395760] thunderbolt 0000:c6:00.5: 0:5 <-> 2:9 (PCI): deactivating
  [  168.720124] xhci_hcd 0000:c6:00.3: power state changed by ACPI to D3cold
  [  187.111061] thunderbolt 0000:c6:00.5: power state changed by ACPI to D3cold
  -- replug --
  [  221.574081] thunderbolt 0000:c6:00.5: power state changed by ACPI to D0
  [  223.466095] xhci_hcd 0000:c6:00.3: power state changed by ACPI to D0
  [  224.732725] thunderbolt 0000:c6:00.5: 0:5 <-> 2:9 (PCI): activating
  [  224.734106] thunderbolt 0000:c6:00.5: PCIe Up path activation complete

  State afterward (before touching lspci):
  - 0000:00:01.1: STILL D3cold (suspended), wakeup_active_count=1
  - gpe1A: STILL 1 (did not fire at all)
  - IRQ 33: STILL 1
  - IRQ 40 (0000:00:08.3 above NHI0/XHC3, stays in D0): 2 -> 4
  - 0000:01:00.0 and enp96s0: ABSENT

4. Register proof right after hotplug (`sudo lspci -vvnn -s 00:01.1`):

  Compared to unpatched 7.3.6 (which showed DevSta: NonFatalErr+
  UnsupReq+, UESta: UnsupReq+, and RootSta: PME ReqID 0009, PMEStatus+
  PMEPending+), [PATCH v3 0/3] clearly cleaned up those status bits:

    DevSta: CorrErr- NonFatalErr- FatalErr- UnsupReq-
    UESta: ... UnsupReq- ... (First Error Pointer: 00)
    RootCtl: ErrCorrectable- ErrNon-Fatal- ErrFatal- PMEIntEna+ CRSVisible+
    RootSta: PME ReqID 0009, PMEStatus- PMEPending-
    DpcCtl: Trigger:0 Cmpl- INT- ErrCor- PoisonedTLP- SwTrigger- DL_ActiveErr-
    DpcSta: Trigger- Reason:00 INT- RPBusy- TriggerExt:00 RP PIO ErrPtr:1f

  And the instant lspci woke 0000:00:01.1 from D3cold, pciehp
  immediately enumerated 0000:01:00.0 and 0000:60:00.0 (igc / enp96s0
  NIC Link is Up 1000 Mbps). So the link was healthy (not disabled by
  DPC) and disabling PMEIE in D3 prevented the UR error, yet ACPI GPE
  0x1A still never signals GPP0 wake out of D3cold on UM5606WA BIOS
  321 (FADT PCIEXP_WAK=0).

5. Side effect to note in Patch 3/3:

  Because quirk_amd_usb4_rp_no_d3_pme_irq() clears pme_poll = false
  whenever acpi_pm_device_can_wakeup() is true, even the
  d3cold_allowed=0 (D3hot) polling fallback is disabled on systems
  where _PRW lists GPE 0x1A but firmware never fires it for GPP0.

(I did not run an s2idle test in this state because it would trigger
the same mid-suspend pciehp D3cold->D0 race and hard hang.)

Given that Joe Curzone's Strix Halo (ProArt PX13, BIOS HN7306EAC.314)
also has FADT PCIEXP_WAK=0 and exhibited the same stuck-in-D3hot/D3cold
behavior, what is the right path forward for AMD systems where GPE 0x1A
never wakes GPP0 from D3cold? Should Linux keep these Root Ports out
of D3 when FADT PCIEXP_WAK is clear (or via another AMD wake check), in
addition to preventing pciehp hot-add during pci_pm_suspend()?

Happy to test a v4 or any additional diagnostic patch on this machine.

Thanks,
Marco
