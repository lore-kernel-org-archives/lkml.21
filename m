Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764909;
	b=j42stkdj+3tcki9opArybszqrgXyD073mQKPKwWQuq99Kg/hpm+f02gOvlXdDrZuERal
	 MluYV7nIrRKyp1Y/XSgsUDOkbVnYy6mo9nUmAdjhT0q9d0amAH5k++F8giomjxVQTCgjX
	 u3pXvF8zfCa6aWpuVkHx1QwcUzyURiWRufgOLti/GBw1PylIWqoPPytGKg4Gh67HItwND
	 WXm/i+ToVUjFg1Of7N1hyDlLSnie4FKQ+j2O0uTJcWGFgAwm2+8a0WAOQHsbDNFI8TskT
	 iPJJny6ftuFYoAV/0v7jmbF/gWeCMl9FkE7nKUNgikthXUX0pUpxeUujotgsx/Tsaxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LVKdQsNmk2W035XBlnLMKfnkAogBRpuSq7BHRZBqQFw=;
	b=mLl4RumcL3DZ8QfR50a4KxU2qcGtY5KMhmj4KYC/2/DDVV2qPMDITcxl2rBxVeVrqaED
	 ZdQknN8K/ovI6EE+PsLi4upU6r3Q9uKR9kcOpPFsv0YktbBlhNY1UbFncqb4oZ4RkvkRu
	 YaNO2z6nEjXuc6gxfTYa/KuuNOgFMGQHX4nV+rlffCaEJKDFrvIFDMAxnx7RnUqGpTl/Q
	 y1q243T/cg5Gn/DoOm3dfZe2+KkXpBF9V9iDDi9E74kmNf0cHWmHtVIrmbNPcm06ZVCLB
	 i3eSr2Byw/Yj7vhkqFbrki9r1CChgMxEh/YI3PDhqZPH4agkrc7QS3GoOhBPkAsh9Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ik3oHmnu;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F32606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F32606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ik3oHmnu
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9ad194012so497069a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764908; x=1798369708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LVKdQsNmk2W035XBlnLMKfnkAogBRpuSq7BHRZBqQFw=;
        b=Ik3oHmnu8LLdbmFBakbSa+Q5MKnr4SXVfoKR2I8gcYNsvpPLTsjD6Q6FqECbWFBN/S
         iwr+qCTaZshlVR8NKxKoXpDw4yz2PZ9aOx8YAq5FrJNYOzQ4IQV0PpeqI7Sml8yXOj5k
         43yeQYr26BjIJ+g5+sY1fCiAkoAHlKA2T1Hbr7xPcswlNr3Jc2Lu50/vRo4IoeoFG41O
         zAxcnrT4ottvCH8cKhhp3SsYEv84cxYmp8DJJnjtIbq9vjOiVh143itbSxJjAII2SG2K
         DTFrIY4W4ialpV+trRelx81Fq+FxZK8Ns70GYj/lAk8Yb9677Sq/QgF2Y9fZroqkd75d
         NuaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764908; x=1798369708;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LVKdQsNmk2W035XBlnLMKfnkAogBRpuSq7BHRZBqQFw=;
        b=JOe7NWDFtCmwbr5MF/uQP0Jg2kPq8WdPe62pxRs+z+odrEadJjkYXtILJCtsmdVF41
         GG4ptDbBi5ZO0QxhRBEjdhkjl9PItPE8eGI8l1t5gUYN8gNk9NcKJaGeOqV1zQr/HgS/
         1BuMXh0ThqhYgBzuB9jYWLxYBPBeVGuLsyu7JQB5cHNqEBFP1J2E7y3sBuQk4XQv/TZl
         MO2+zVfAisnheqHkLNBqnWmT2/pvcmR2qDL97cgEUIY1CFgv2hgEspmGccVtzrxuTPKu
         j+hl5PeOIEcm1UaESTW88oCrRS50XHtQYCdkqZbXJ9m/gXXN/anXZiGj4lqqlV06sVxr
         lIAQ==
X-Forwarded-Encrypted: i=1; AL+hErEnmHPxR5okrHR6ZrRhW/1QvJwMMaqFCpiRUwZP93oL5x9zWGhKfztd0UEKV0hduv/IgAeeIoizhcbGv0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5hFyxzbsuZ4FSgt1PHcLcTgJfOAo+Kii3yv131rwF1wym/e+t
	a8ugHvr+17boNpL3LfLvVyx8NUTnBcTvII7eTe+bd5lHD4U41ptc4hqs
X-Gm-Gg: AZFdTZcA3Q+GaLh11+lhSRX3vk036q9QeUuYTXDMr63VF7jlmyL0S2bWsnknOBxJwPO
	bcS/QV60XvF8t182lhgELcZwZfpDVkYBPO31PVF85DklFKlhF1zR0I+kEgS637xq83cGM/8CcpX
	N7Lw95UcPHf+TuE9kG6FbMHL8qGCgI/tZxiMLNBiwCxmylOhBX0JLsae0/Lqbp1proKtOThk+ve
	IWbJcX7ZihNdNCF74AJQq6rJr7Qnh7fCYeITDBA7HfpcA5TYhvgQsgd4ogyvElRpp5Bwz+3X6li
	cf+N80+5h/TYwhAw/j3IdJdlsQ9QHq+jronFsgZQt29SZi558ioHFVl5+o7p72DMN6/S8cmfju8
	AMhXfdLaAmUXeSS2z1b4lPtzwpbM97rgLBQNZeMqwqjGW/Xg5lKnn7yhVemSF6AaZkbSUGHSRBF
	VRrx1MVipLbag+IOAGDlquTTJ5P+nV1d71vEZ9+SaZtU0NEyK4/qOj5hHKs73MoM+riBdfxPvEO
	yJrS/H3k++W2lCxPtnKkl8TOTBdFJk5J47GmiaJqdN+5vCiR8nnxz+0+joE8XIBqbWHRbC8AaWJ
	A1464Y6lnalFZr1yXIK7aGJNBK9eqAzsAa7K9vyJ+znobemgqLtWZuonpKEZp5s=
X-Received: by 2002:a17:90a:2cf:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3b9b78bd12dmr2096696a91.0.1797764908563;
        Sun, 20 Dec 2026 03:08:28 -0800 (PST)
Received: from localhost ([47.82.67.168])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm3710154a91.10.2026.12.20.03.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:08:27 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: nicolas.dufresne@collabora.com
Cc: tiffany.lin@mediatek.com,
	andrew-ct.chen@mediatek.com,
	yunfei.dong@mediatek.com,
	mchehab@kernel.org,
	hverkuil+cisco@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] media: mediatek: vcodec: fix decoder child device leaks
Date: Sun, 20 Dec 2026 19:08:18 +0800
Message-ID: <20261220110818.47820-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <90a604622a614a2de95820bdc73372a3e1d7fb41.camel@collabora.com>
References: <20260921090808.336112-1-lgs201920130244@gmail.com> <90a604622a614a2de95820bdc73372a3e1d7fb41.camel@collabora.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Nicolas,

On Tue, Sep 29, 2026 at 04:26:54PM -0400, Nicolas Dufresne wrote:
> > @@ -569,6 +571,9 @@ static void mtk_vcodec_dec_remove(struct platform_device *pdev)
> >  {
> >  	struct mtk_vcodec_dec_dev *dev = platform_get_drvdata(pdev);
> >  
> > +	if (dev->vdec_pdata->is_subdev_supported)
> > +		of_platform_depopulate(&pdev->dev);
> > +
> >  	destroy_workqueue(dev->decode_workqueue);
> 
> This was first for a reason, please keep first.

Good point -- queued decode work can still access the child hardware
subdevices until decode_workqueue and core_workqueue are drained.

I have sent a v2 rebased onto current mainline (after commit
ceb6e96122e1) that keeps the destroy_workqueue() calls first:
- in mtk_vcodec_dec_remove(), of_platform_depopulate() now runs after
  the workqueues are destroyed and v4l2_device_unregister() completes,
  paired as the subdev branch alongside pm_runtime_disable();
- in err_reg_cont, of_platform_depopulate() now runs after
  destroy_workqueue(dev->decode_workqueue) as well.

Thanks for the review,
Guangshuo
