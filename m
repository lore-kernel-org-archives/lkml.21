Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915251;
	b=v4JCCq4Y2G9TCCm9Po7mlqqOAOTt/k8Xjzpf4q/PlhJdCZ+C8VABOINMavTT1FHhv7c0
	 Hr1M8fZu8QHZxZHwn/AL6A3Pd7WSoRbIFQ2oO8Zs+7GOfK04aL7tGLIU04Cmx4u8NJhep
	 AGxa4J8gwxwGrwvKfmQh7QGx3FlZzUlIvqdkiFE+EXkYqOm9qWT1n3lVqtWVSfTXKNHUz
	 V/aKCgprB8jEbFf1djDeyLOoplTK/x2MS8FvLYkK7FAW3cGlnBg+L6yW5g+CXlcnBcC3W
	 n+5AejS9eCHOhrB9PrTWbTZDcSaxzmGzoVBjffbQXq9wT4xGrj62ZpSHqN5vBAU8AxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DkHGCINgDSY84XSZdRdJT6+Kw+hkA0hFj/JfKaJaT2E=;
	b=yIF2ZIbaOhv6x9OUBKpgQfGk75FSMq+b13rudg1RNGq7OXpyHTMl0o9IzG98CAjsvJ4q
	 Bvl5NowDWhxqgeadird06UP/Q86iq/QSGTde46oaaNXA7hsBUWcNDpwq/PUGtQkwropwD
	 SJsDaHEd1++YmF2BOAC+PIpTrdccztTs4ru9T73yU8hJIpOmCI023TkayVhYTpwEvasym
	 nW+6Gz7rZa6VzjTy/Xrz0pBSZuR+5RZNao1/x+atnhf6hGJ6abZeSKYNsRquuZoa8jHmS
	 ckkrX3Nsu/zgwA2ZtkOi9lc5MgmDscSeSqRdmkyxjBDt4DmCieuCjUaWMk/8BKDHMnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ig2es2Ht;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A49ED606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A49ED606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ig2es2Ht
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso492567a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:54:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797915249; cv=none;
        d=google.com; s=arc-20260327;
        b=SNAUiaCBIii0Orm5SIA2m4Ha8APr4TMg2sriOSd+nw7yp2wCL5SBO+MMzF2TdOeD+a
         fwOc49pb33oY5qjYGf0LrpoP2vgqy+IeM0t/LuoprQmRfP7bTV/ZJlMwjphJAAadn4Yd
         D/h4YVRyDOB4xH/KZ0UeX8uwrunx1J4O0Pfti17+zAXPtQ/zxYQICDPS865CreGMxVvl
         O0WXoDrowxrzm6hA81dmD9Kzde9bC7uWDpvof8SzuL5pE3SHy0qH/+1n4ethIx4eEzf5
         MPNg4k0/QrDzTvwdNNXElGNCqelG3qhQLP20Sj2sE0/QMha68YdpAzOUmNi/H7zYsYzT
         GhOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=DkHGCINgDSY84XSZdRdJT6+Kw+hkA0hFj/JfKaJaT2E=;
        fh=+VJKJjRPTOyLnkdxX+AYaiMggGwtGd/IMbo9G26t3f0=;
        b=W+9eCCsUTVb2bS4Y0ha6mekkbci2p3oY95qkZZHa/E2LllPmIesbjZoIOHJoFumXKw
         hNAev1kLMq4TYiPRbxmQ9VbQehaAhS5VaD1YarxmoJ72PkmmBlP11XSK1JW8a0Tgkzz9
         wLilzKhwv85tSmFaaH5/SZ5XEItmW/BSBsD3bZFBad+yRbyDDGrro4Nce5VXHoQnCECc
         8kQD7VGE5jcZlWqpQPx9J7jvoCzy8e3e4DLPr6GFybax7jdFCBd4/tSoNMLVo2CIHvhB
         BDynhgsMMKYrfTcB3+Q+taHdBL1QTZqPZelOlXRDLTqwDqzKua0TiZ+CGZcgzrPqjn6d
         uzzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915249; x=1798520049; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkHGCINgDSY84XSZdRdJT6+Kw+hkA0hFj/JfKaJaT2E=;
        b=ig2es2Ht6V8ns+cnF7JFe3CvQG1PZ0Gqcyj8T0Iu5WUYcRBsD+OZs3FDn+p6dgOIHL
         3XlAmhtmOulTm7yJ+oW/z16aVGJZojIb3WKrV9jd3vD5c1E6dg9qyeQUNqougLilQ4G3
         lADugdwSOCvCqnDHbJGKxhZPCU7IZNg98YIX8sOwvGV/o3iEaK5Eajwo+byCI8EgM+rR
         3A2lq+v81sY+vnacl14r4t8gsjbh5AYD/g9XWXKxRwsPHoELb1Gd1z2l6z7uutc1QI6R
         EuvUpp+6Y9HnLzVIoh6+9Gus6tBra34QznXoXj4BPO5kZMBHE8Ip1mojTB9MoneUBhn1
         SyYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915249; x=1798520049;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkHGCINgDSY84XSZdRdJT6+Kw+hkA0hFj/JfKaJaT2E=;
        b=sPg0lRuxu9Fk51wIqQuslxhGLFSdyaE4gtt+IlIWbpzNHjEa43aaUohiNaZfU3Je9+
         KmN5zypt63LiRh66gX68rBm9kjbArdJWxteG9uDeJKMJURtygcUy2+ce/wMX5zuXKbq6
         tKki15K32S2C7eF0mtjcTmaA6Ku1FCMPITIiSbbs9+2nmV92SDslXwZsM3ks7IzCCrYR
         9Hw8knB62uxoyL76IgX06GNBDS2I0c/rZDvbPBqORpnuGqqEb3I4wbWQXbisrbqB9qxP
         nmVP/FtcNEcecFpuGnQgE2QH8eM+NdOrTPpeShRtPd67t+3awUkIQqo5WXxTf7jT6J0V
         2Wdw==
X-Forwarded-Encrypted: i=1; AL+hErF72TKsM5GXlJso2z/LJ7bUIvATU0/NHw1DxLPrIMZkEsAokmuGHMhd7Yb4hcVY0So76GI6TKy+pmIbbT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkxXeKdmRibjsYl98VGehVBQ08op6HLJ1q32X0SC3at/0WSJ9F
	YMV7jQ6j9WTv6Y5PnvaKlrJInrzKubncOe89vC+dhwLU7BxZb4m7iStPcag3x0yD+OBemEBm3FR
	ia7gXy+KJFH0gleObB2jvRc1EHz3f6+I=
X-Gm-Gg: AZFdTZeRtADNhP8KwrRQYlA/HqaTEZQNWrd5COYYjHuYlPTtWP87NLCzxSoVWMf6oML
	b8HbbX9Hy7oGZgmQOEEpRGFEIR0/6jrEjwA6IMzglWer0IfP+HESvnd0f/byhekJT63o/G88a6i
	WhQJ57n45fABWKmqEpI7S1InOT0oWDFsldPNAVKpCnwxCVlKcgE98OKZloMYK9yfCABAuEXxmQR
	v8FEhfXZTGVJ1Uf+uJ7/OskMPU8zXhfxhMgQ+CkJ/0e1K1f5bYmkqOVDpTQlA27IWj/e7Ts5wqL
	j9Wwt+zQVWRYKuPfE3lfi8cry0UMY5hDg6mTBN+4EkaBpf3gd8Wlv8Z6fKuVpKuAZXCItDTSgHk
	nZQShLajljfw7n+nzdc2txNrJFQFBd0HDPoRM+0H7f1z3xxGNmHZz7ryPYJNTQjn8TkkQHEGziO
	lP90yXOjEJmNf04KxE/uPf6sm2ao+5C59mJ+3Q4sE++3cINTz/gq8xaRFhk0UGOvaT+I8wgNrWX
	3M/5hsfshf9ciN751SxJgW420R6247/uqzzb9EYAn1m725hKa0xA3pFOKBI/vGk6mk6SUPwoG7e
	nS2xYA==
X-Received: by 2002:a05:6402:5c9:b0:6bc:5f9e:cf15 with SMTP id
 4fb4d7f45d1cf-6d300085065mr460919a12.32.1797915248992; Mon, 21 Dec 2026
 20:54:08 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 20:54:08 -0800
From: Coldboot48 <fpestudios48@gmail.com>
In-Reply-To: <20250710-qcom-smgr-v2-0-f6e198b7aa8e@protonmail.com>
References: <20250710-qcom-smgr-v2-0-f6e198b7aa8e@protonmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:54:08 -0800
X-Gm-Features: Aa3M54pLtzRcbzhsFROtvUAVyBUTw1bCi8hszWxOWldnsqZ5C1GUE2svB4A4v48
Message-ID: <CAKtGcbm3F0nSkYSLKWFQUGDzDp38YWZhogJWs4ZBq_-V+uCkUg@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] QRTR bus and Qualcomm Sensor Manager IIO drivers
To: Yassine Oudjana <y.oudjana@protonmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yassine,

I ported the v2 QRTR bus series to v7.3-rc5 for a OnePlus 11 (SM8550) and hit
a sleeping-in-atomic bug in qcom_smd_qrtr_add_device()/del_device().  The
affected functions only exist after the series is applied; mainline still has
the old net/qrtr/smd.c without add_device/del_device.

qcom_smd_qrtr_add_device() and qcom_smd_qrtr_del_device() are called from
qrtr_endpoint_post(), which runs in the GLINK RX interrupt handler with
interrupts disabled.  Both allocate their work item with devm_kzalloc(...,
GFP_KERNEL), which can sleep in that context.  Trimmed trace from the device:

    BUG: sleeping function called from invalid context
    in_atomic(): 1, irqs_disabled(): 1, non_block: 0,
    pid: 0, name: swapper/0
    devm_kmalloc
    qcom_smd_qrtr_add_device
    qrtr_endpoint_post
    qcom_smd_qrtr_callback
    qcom_glink_native_rx
    qcom_glink_smem_intr

The modem firmware on this board restarts every ~13.6 s, so the warning fires
about twice per cycle: 79 reports in 536 s.

Switching those two allocations to GFP_ATOMIC fixes it.  After the change:
0 QRTR BUGs in 392 s.  The modem firmware crash loop (rf_nr5g_instance.c:510)
persists, so that is a separate issue; I am not claiming this fixes it.

The change (measured against v2 rebased to v7.3-rc5, so line numbers may
differ):

diff --git a/net/qrtr/smd.c b/net/qrtr/smd.c
index 40fd32f..6b11ef0 100644
--- a/net/qrtr/smd.c
+++ b/net/qrtr/smd.c
@@ -165,7 +165,7 @@ static int qcom_smd_qrtr_add_device(struct
qrtr_endpoint *parent, unsigned int n
 	struct qrtr_smd_dev *qsdev = container_of(parent, struct qrtr_smd_dev, ep);
 	struct qrtr_new_server *new_server;

-	new_server = devm_kzalloc(qsdev->dev, sizeof(*new_server), GFP_KERNEL);
+	new_server = devm_kzalloc(qsdev->dev, sizeof(*new_server), GFP_ATOMIC);
 	if (!new_server)
 		return -ENOMEM;

@@ -188,7 +188,7 @@ static int qcom_smd_qrtr_del_device(struct
qrtr_endpoint *parent, unsigned int p
 	struct qrtr_smd_dev *qsdev = container_of(parent, struct qrtr_smd_dev, ep);
 	struct qrtr_del_server *del_server;

-	del_server = devm_kzalloc(qsdev->dev, sizeof(*del_server), GFP_KERNEL);
+	del_server = devm_kzalloc(qsdev->dev, sizeof(*del_server), GFP_ATOMIC);
 	if (!del_server)
 		return -ENOMEM;

Is a v3 still planned?  If so, would you like to fold this in, or should I
resend it as a formal patch on top of the series?  I can test a v3 on this
device if you post one.

Separately, the same port also needs a NULL check for ep->add_device and
ep->del_device in qrtr_endpoint_post(): only the SMD endpoint assigns them
(MHI and TUN leave them NULL), and with oops=panic on the cmdline this board
did not boot until the checks were added.  That is a separate, also measured
issue; I can send the small diff separately.

Thanks,
Coldboot48
