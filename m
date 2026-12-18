Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613237;
	b=t6eZwc9MYGyLozXYYtVNtcA/jv6Pl9DpuUvdxbQQZbbuzYDhRTUsmfXj8O4NqvomC7kl
	 9xcMTcJeorqCubSa78e33GBM1lQL3eLlGQmBxHqShjangOUF7XOz0YgLDiL9nwu2+9qS+
	 7aymqDZlP8oMDNp5jo+1HnH0WXiPD1pv1Z1l05WlccZW5IvJX2ybls3kobBwgxNa+aGRV
	 wwocloHty4+g6/QikDElrzC8rB5xqiHms2E3n8/8Ex9c3Tv8WxSE3Kar30l1terFXfDNy
	 cZxKxT1ct8wzMLtd9jqK5uuNsfGtStrFe07Y3j4Jl6oxKNaWUNwahVujNG6QGWuqsCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MJf1VoIysOUHZ1HTgy3UMPwag3WpDQO0Z6miExgtpcs=;
	b=huY0YYgy3NBFD4Z2qTzoTFP1hh1ZOcTCP43opK1bSeoDgbXhuJL6zssehdCHMHQ4Nl+j
	 RHOfPKS3R9ccjuKemJMQMvH8aImespTss1YtKW+rIMFXMneuaLi+jPzWNBWDXFVHL4NMX
	 EG/xWWGMZ6+bBf++QAwqGEwfpbREcsfOb3p0kmE78xVUlJsEuXgaEgtCYo4Q7998qHj8z
	 vB3GuRgsPYcUsVMJ2rGdFZqX8YS0OzmFMLZjLO4ULZ93XxVeW2M1OM5jpfiUSnSxZvN1c
	 eyuYeCvzlwr1hFoDowh7+NKoMdN/cTV8qrphKp4X3K8ZJz+ecJy/Bqdw+JXV/zGsFBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nd0OKdrE;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB375606A682
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB375606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nd0OKdrE
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso2434663a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797613236; x=1798218036; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MJf1VoIysOUHZ1HTgy3UMPwag3WpDQO0Z6miExgtpcs=;
        b=Nd0OKdrEuFbfwi/ZebLx8IPuimxlVTD7sRtWOMszcGqyDmfEwkpokgSb8IRnRNuytb
         pIjFUkkZIVmGkbPYHMZHAI11GHydHiZSAv3rOw3PVGplqQ8ok3YY1aLBGOKt37/Op4A3
         sa3aLKgycIUz1j12+ra6fS+WQIfOss8BhPUwfGNS9HwKRkPebfvuStHMlLFLbp2/Rt1z
         +wAvIYt8oRWDSmhKb8/TXSmZLzcBPpnM4S2Uv6c2NgDOkZhLIU1ivprFfuRnpWfdwsn1
         2uo54iM72vqpLvlry4An2vdKOmZdkwAE6tysQRxDd46U3bEfLaKxuCx+AojlpPPSnW1t
         Vyrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613236; x=1798218036;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MJf1VoIysOUHZ1HTgy3UMPwag3WpDQO0Z6miExgtpcs=;
        b=kDfT/QL6QiwJg0bDP3bvE8pOQi5pmRS4gArfy6cChFa8VdzTZ6GdBkGX7Q3pRiEaup
         9o9zNZhrkre/2SUidO6fgdqiJ31U/ueYcAn9dEo2LToAJ3c7y/41smTmd+0MpatvAjNg
         SStGO5aeX8fNVOWKNqzvlzIb/I0RFZzpUliW++2/OK1DlqTg0K/k+9Ni8xCQFEeFTrE1
         +NdLywbOTs5qsVBgyoM65JhoCUSo14Fi/CM6x2olTPK25pONm/Ft8BAT+fWlPDgo1g9T
         FBhjnSTYsHDdL5eaJLVfg9yb+LNJYq6f7ueAH1BKoPe5bRfFH9R0/Q9J8bRUFn0y14zc
         jq4g==
X-Forwarded-Encrypted: i=1; AL+hErHWROnvvMOoMtD00SKxY6uH9hzOBW77NcNTbXb2XrrpfRA4WekVZ/ixZ6rrNirL9NDNtvRo7+aFKNoE0FU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaYQVFFvbuafunZFx2OqIYnLtIknWONEnAYZ6bKE+LR7adIpjl
	Q6NPfLuvQzRddcSWMNDKZCjqN8IVlaZPCATF60UKFTjXIP72E0BYVX4ZGGd4oLoODA6BcAJyyvf
	xSjA/HgSCWAt1YCQ0dcRW1Vg1cfoGsabm2w==
X-Received: from pgbbw23.prod.google.com ([2002:a05:6a02:497:b0:ce1:687f:8165])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:e113:b0:3e1:9220:9d10 with SMTP id adf61e73a8af0-42b453d84d6mr2847516637.35.1797613235850;
 Fri, 18 Dec 2026 09:00:35 -0800 (PST)
Date: Fri, 18 Dec 2026 17:00:35 +0000
In-Reply-To: <20261218134501.3198-3-sieberf@amazon.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218134501.3198-1-sieberf@amazon.com> <20261218134501.3198-3-sieberf@amazon.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218170035.1261019-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 2/2] PCI: pciehp: Remove devices below a slot whose
 power control reads off
From: Priyank Rathod <rathodpriyank@google.com>
To: Fernand Sieber <sieberf@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	nh-open-source@amazon.com, Hendrik Borghorst <hborghor@amazon.de>
Content-Type: text/plain; charset="UTF-8"

Hey Fernand,

On Fri, 18 Dec 2026 15:45:01 +0200, Fernand Sieber wrote:
> Skip the early return while devices are enumerated below the slot, and
> remove them as for a slot that reads powered on.  The same applies to a
> port that no longer responds, whose Slot Control reads all ones, which
> decodes as power off.

Sashiko's deadlock report on this patch looks real to me. During nested
removal (`pci_stop_and_remove_bus_device(D)`), `pci_stop_bus_device()`
stops child `E` while leaving it on `D->subordinate->devices`, and then
calls `pciehp_remove(D)` -> `free_irq()` under
`pci_rescan_remove_lock`. If `D` reads 0xffff before
`pci_dev_set_disconnected(D)` is set (e.g., during safe removal of the
upstream bridge, sysfs remove of `D`, or before `pci_walk_bus()` runs),
`pciehp_get_power_status()` decodes 0xffff as `PWR_OFF`,
`list_empty(&parent->devices)` is still false, and `pciehp_ist` enters
`remove_board()` -> `pci_lock_rescan_remove()` and deadlocks with
`free_irq()`.

More generally, `pciehp_get_power_status()` doesn't check
`pcie_capability_read_word()`'s return value or
`PCI_POSSIBLE_ERROR(slot_ctrl)` (unlike `pciehp_card_present()` and
`pciehp_check_link_active()`), so 0xffff decodes as power off while a
disconnected port (`*val = 0`) decodes as power on. Letting a 0xffff
port enter `remove_board()` also skips `pci_dev_set_disconnected()` on
`SAFE_REMOVAL` (issuing `PCI_COMMAND` accesses below a dead port) and
still hits `msleep(1000)` after `pcie_do_write_cmd()` bails out. Bailing
out with -ENODEV when the port doesn't respond avoids treating 0xffff as
`PWR_OFF`.

Also, checking `list_empty(&parent->devices)` under `pci_bus_sem` without
`pci_rescan_remove_lock` leaves a small TOCTOU window if the last child
is removed or rescanned concurrently before `pciehp_unconfigure_device()`
takes `pci_lock_rescan_remove()`.

Thanks,
Priyank
