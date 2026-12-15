Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376593;
	b=pEcUZUgx1u0ie64rMrjYtElLvHic56trAkeUb4r6VtPG2Al3v9La3KWpymY2yWdUkJK/
	 /rsUsloOAx/t6ZAQqxfcUBsKOVrsCaYLFh9a3blM+/NKVyJ0DuOTbbtX8YX9dqjTuzdHA
	 p+A+bGBW98fNY4adaDx8wjSVWmfsZZNLwFpTzGPJzL3Arn8wDtxk0a0SRLTuKobVF7+jF
	 2t1WBxp8kXBv538/WndUXucZxCDbZ3Vgi6x3ORAU92YkVF35Ow3U0W+jLO1ldfjgANQpN
	 hn6jzu6EGIiEaWEF4fiUp4lOzrmNKUMaE/sj4Koa5YzskMA7XVnCr21yfOwbTI0wBdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=b9mZvxQE3IUvNDpNqsj0szLehSiuZkobv/P7AbCJE8w=;
	b=Slr+TxHSFniZ0/alqghfXkOFPK1Fit2IJ4ZiDOPpj9gPGdz5oDCaFhzNNRhZUsAbiGma
	 E4MmtH+5817BJAtLAUIGKclIt4B/ljCRA5Y3bbxXXhxyQ9vvJSvKNG6laS/+DsBmAaauc
	 rIBM8kkER68DJRzGc5yz96e0fOPnZ+T+eSL5NaOghlMBBKcQw5UbdNFsIlQqCSZnDuSE9
	 ldsQ0vJURDbDutqjUid4f5IZbcPuIk8vipk5trX72SaT5UpiTRNw7ztsRea6+KfoKQlKJ
	 El5YcMXhMe0qNYfYmU/qP1SxHv+6nPXXEDMAwUamcY7lLlJr4hb8ZKXD1jhsH1yQCxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KZ5I1E92;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB06606A32C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB06606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KZ5I1E92
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-851f720d7afso932897a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376592; x=1797981392; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9mZvxQE3IUvNDpNqsj0szLehSiuZkobv/P7AbCJE8w=;
        b=KZ5I1E92Vrvsqt1aPjKHCVUKIyV0bBYy5ErwAuelro19AWe7nvAH/oenBdYseg5UKt
         ERLg1kkO4+i5cAjFmgJVVDFc28b5A4g2y0EbKInF9gromMlOBv2evsJSsDFINrmh9Wdf
         eHvSDvzLTXOvBsASrqSJK1woA+bcwoMPL0uNYX0+FuQl3BdwbftLkE0vE2iUnuWRDc+4
         9loxEREAEnth427VK8CJAIrZvEP5tyWj7PZtwHMNIlXRUG+8GwPgsIiEXv1z8xO/mT/A
         zr/xPGose6RuyhgwZekD3CCLhzEpIX462JZsMTgTVdewa5zmfXNbGy+rxfFJR8Iw3f4h
         MceA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376592; x=1797981392;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9mZvxQE3IUvNDpNqsj0szLehSiuZkobv/P7AbCJE8w=;
        b=0vRzc2fnPszirCSzRRHvB3ZXaEC1BtfZauaUJ4RnSnXdG5I8rrVXRIUyRgwl5JNytV
         KdLwYnWuz1fxYZe/LiZ0TP2Aow0acwryirdE6TCoegJi/hspkL93jCSirxuCECf2+eVE
         W7fBFK8mdK7QoUXpXFYhHdPoXY3IP8ej3ay4FB7xiX/8K2VzlgpPHr55xqmtgD/qpcwD
         c500ACx3LaF/yN0wLk60dTo0DlCyF7CKVfM0dY/cPKH6jkLyA3uSdDFAj5dhuJV8jMNr
         XsqLWmg0FLfxGsGr6NldbZRADPsdJmKsADZBVvsb5tHSFquG6a/UOt9AOysXoG9VavgD
         Yd4Q==
X-Forwarded-Encrypted: i=1; AL+hErG2u9MrwgGESO6MJKaCl4GdClNJZJRznb0oHvzrgIyL54eQa1TqnbJwZI8R/v2WrJhyVxMZM5eFh7tKkJY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDp2WGi7gC1gqOLyFfzwbKAflULT+4OetFiFPPzY5SWW3lnSEy
	K9+26SprDjpxIqdCXlkX0H2B7dvk1Jxuk6j0AFsCxbak7b+rYRHnEgP/NAdgOF6eUcwRAucHbl7
	rKMm09tBLPC3WTT0RfyVEFJNqYyhgbxGhiw==
X-Received: from jabfs7.prod.google.com ([2002:a05:6638:65c7:b0:622:e2ef:b207])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4104:b0:716:d5d7:6104 with SMTP id 006d021491bc7-71ff1f2598emr234846eaf.15.1797376591877;
 Tue, 15 Dec 2026 15:16:31 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:30 +0000
In-Reply-To: <20261204181556.1418843-7-yazen.ghannam@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204181556.1418843-1-yazen.ghannam@amd.com> <20261204181556.1418843-7-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231630.143220-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 6/6] PCI/FLIT: Manage Flit Logging on Endpoint Upstream Ports
From: Priyank Rathod <rathodpriyank@google.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-edac@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yazen,

A few things I noticed on Endpoint support:

- Strongly seconding Sashiko's vfio-pci catch: PCI_EXT_CAP_ID_FLIT isn't in
  pci_ext_cap_length[], so unassigned_perms leaves the capability raw RW
  for guests. An untrusted guest could set trigger=1 to spam host AER or
  flip SIG_SFW_EN.

- Non-FLR resets: the commit message notes FLR doesn't disturb Flit
  Logging, which is true, but pci_reset_function() also falls back to PM
  reset, SBR, and ACPI reset (and DPC / bus resets do SBR), all of which
  reset Flit Error Counter Control to 0. Because flit_service() doesn't take
  pci_cfg_access_lock(), AER servicing can also race with endpoint resets
  (including guest-triggered VFIO resets).

- Defensive check in flit_is_endpoint(): per PCIe r7.0 sec 7.7.9 / 9.3.7,
  the capability is only valid on Function 0 and never on VFs, so guarding
  !pdev->is_virtfn && PCI_FUNC(pdev->devfn) == 0 is cheap insurance.

- Same pci_flit_exit() / kexec teardown gap from patch 5 applies when an
  Endpoint is removed or unbound.

Thanks,
Priyank
