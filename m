Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461052;
	b=pWRH9rDOidzIkKGAXEx6oJ32LCbVubZ1vQdYM5MzfnIsfshq1aYfLJBqyr6knjD2hBJk
	 R2fPlp3uQGEbpZ49RexitPX0nhZORyNV2xpWIfJ81j451fh6x1dk99OCTZg2AkFXFST20
	 +l19uXjGQ6li1qYtA7RZt9nCR51Dj8KCcMFnX9Qh3U0Zvm3tTRyuLMYQBaYEAFNMOI4dt
	 gZhCppo6Lvv1EaGiusyxoZlUkItuSj1tQgTSrGHE590fiJ4Av92Tn0Q0YBzdQOBHXV0p3
	 2yiY/jHCHCOdpHFVc2mqHzfT+63t2otJgiyDL8/OZtFKDfgZE3wI4uXTNb/cmoVZqtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461052;
	h=DMARC-Filter:DKIM-Signature:X-Mailer:X-Lms-Return-Path:From:
	 X-Original-From:In-Reply-To:Cc:Mime-Version:Content-Transfer-Encoding:
	 To:Content-Type:References:Subject:Date:Message-Id;
	bh=vmZ+PDvm15EFaBVVr1LUgr+WoCpHe1gsxpXKE9nm34M=;
	b=lSk7YD3rfREeGotzWrlrMGXBmqQvDMnBD//LPgpIbTpLjsgEvwX83DDoZj7xxdXIQKu4
	 OTdBpa2crP+eNXaCZ8gWI/NjUVFB8kSc4ZuR8LLaj1oqwWF2b0kz+mix9m52LbwNQKuXG
	 Ev2EJMw3npznaqnCRrPXItdE7Vy34FtPaMQGTf1EMsNXXo+gcBFW/rSeF1S5x+n3ca1tv
	 g/deNrDOZwgB3hlyhy7dHigSJyqllSRWVFDJR6OzjGHihP3nMSdrpB8/+nelWYASMbqcB
	 JXCAp+Gmwf2Pwug9wdt3W6VAJ1TSN/eE4yUQPnH8tRzvejDSv+K02UitPuhLow1lmaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=qQybNFBh;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18BAB606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18BAB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=qQybNFBh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798461046; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=vmZ+PDvm15EFaBVVr1LUgr+WoCpHe1gsxpXKE9nm34M=;
 b=qQybNFBhHsN7wx0n2RPnal38oJrh8FmYn2iw7Krm1PcBknbsXkJVOnxzSsCf7WeVyTVWSW
 3/qgEHu0gEg5aH9+juqvxhbc5PP+TheZ87MjLkY8B/EVBPpcKuGcypBwd4w8OHBAj0zFuZ
 i0+hmYrAE0rTHbrDa3Qk8/q//Mwq0cO0I2RC317oct3bkvJrVZM367Zyvy230tiwvn0Sxo
 PXNY2d5OtLM0wunv2vs/MxulFkrqqDHWTjb5IT7EZTfMvGFIAkv4MJCoJ02oT6QvYTf4y+
 xp4KKPSBGrv7RTxUoOjHkdDd4izE/WrNh8MLg4/pD8J9VMEcgfFOZVRegfp8sQ==
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Lms-Return-Path: <lba+26b325674+f65630+vger.kernel.org+zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
In-Reply-To: <20261222195503.423678-1-rathodpriyank@google.com>
Cc: "Bjorn Helgaas" <bhelgaas@google.com>, "Lukas Wunner" <lukas@wunner.de>, 
	"Alex Williamson" <alex.williamson@redhat.com>, 
	<linux-pci@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
To: "Priyank Rathod" <rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8
References: <20261222195503.423678-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: pciehp: Fix deadlock between reset_lock and pci_rescan_remove_lock
Date: Mon, 28 Dec 2026 20:30:40 +0800
Message-Id: <20261228123040.12850-1-zhujia.zj@bytedance.com>

Hi Priyank,

On Tue, Dec 22, 2026 at 07:55:03PM +0000, Priyank Rathod wrote:
> Hey Jia,
>
> +1 on Sashiko's finding.
>
> Dropping reset_lock in pciehp_unconfigure_device() also lets a
> concurrent pciehp_reset_slot() trigger a DLLSC event during
> POWEROFF_STATE that re-enables the slot once ctrl->state hits OFF_STATE.
> Meanwhile, aer_root_reset() / pci_try_reset_bridge() don't hold
> pci_rescan_remove_lock, so once parent->devices is empty they can skip
> waiting in pci_bridge_wait_for_secondary_bus() right before the
> PCI_COMMAND quiesce.

Good catch, thanks! I reproduced both in QEMU/KVM and will address them
in a prep patch in v2.

Thanks,
Jia
