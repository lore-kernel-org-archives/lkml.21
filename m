Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975177;
	b=YUTz8s86DnTCxAErC7TXq8I4Wjznx4Kn1SNXdtLLbMrRs8g8Cw4VzulUZiZnQOFKN1A7
	 EnlyksbCBHnL+gOY9TbBEbkoWmLFFzWzd7WyoD4Hlowwr3Nvw+X1FLn8cKV3fszNsfa34
	 ffcOL8/UEIeWPySPD5+2RPmOXKIDoeNAMEA3iM3IARGYnSEdGHf5CcyVkpDDK0NVhmrWT
	 8Rl34m1wmZvPvgEZHi+zyiAWa3CLYa5vA2vTI7n5O/MLSDGMSNVTwEzSIdlhojJB3903Q
	 6nzEYFqXg/ElsQY1IhLH3n2EEvTrL+HlZRDHhT3nWVspYOsjrap1cSi81QOUaL1Tzdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xXVRsqx943DCJ9E03nVS3uQTFiKELPubHLV+ZWAClcI=;
	b=dwZ6J2wCqkNMKQSL9adMu7sOpCc4fdzDRpDgQVE1MTyC3L8j9A7RXw6JSV4klirA7b1U
	 //XxWn+0tw3oQ1Pa3h/pvIMaGhJqlzprTDxBLN6Dz+kcS1zAcBxYQaZ2+QFPPn68B1l6V
	 VarzvzZFyd1YqS/oswJfo996kojI0TbqCsjd9YU4oPiNyCovOga+TGmBwo9Tml2vCSg94
	 M0ZHgUDNktMhHKlGY0H9lWrtHNRcMXbo8cbb/7u6hskSF87T+rxndSbUYY84odE2T6X/C
	 jDUXy+9+x6k81n9d6eQP/JpFp9ulnPk8tBKdU5wLFjLumS0vC2UOkAPDIIEZvpDgQPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aqfN4MpR;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 279C8606A6A6
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 279C8606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aqfN4MpR
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1303812666b.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795975175; x=1796579975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xXVRsqx943DCJ9E03nVS3uQTFiKELPubHLV+ZWAClcI=;
        b=aqfN4MpRjjkJAuH3Wty7kJyCzt9stqy3WTBxcvHOvQMCN7rVvb/MKDe85qEopDm/HS
         DPFFw9VbmWT6lTQKKs1UV+VLTk4oGwzxHo6Uf0nR976eLUJ9STTBYKCEbwIDqBN11OPI
         Wen4APDkCzJhOQe2DVU9NdfNetYWsdb+R442iXzdUFi4nRZHhs5wS1JJ8vK9jFBXxL1B
         4g0PH4wWhoZ/QdMbY+/jOvNw6a6NVw6ZWjJedLrZZwLfqdjwJbkNn3XNO/JgyMYY3qlg
         zTwPzOJtraNmzYIhSZrZi5vfs4j+SIJMxjnU68OsZ8Q+9q5vFbMg4nZUHIFjmSrv/t8b
         wwJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975175; x=1796579975;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xXVRsqx943DCJ9E03nVS3uQTFiKELPubHLV+ZWAClcI=;
        b=aeWKz44n2erT+aVA73u8tv88qMIFbUGt/S/xxAYd878/cT687ITNkjxl+SfAFOukyo
         kjNqR/lA+xeMHVRu5n06m4Md3B2ohM52RcjipLADE+1OquHJWrdOyTN3O87JJw5Vokvw
         sGea5e8j/oc66zClpYp2A/D6nTQ7LwLtFcSgFbSaTwQe+rX927nr4IuswBSciq0gF1un
         cOJGb+IFwpqWLZgnuUXnpws0jkE8rKyQLwnT0TITvbycQaWj1Y+u1/xfcwRfAV1cP6dv
         Ms4LJ3saGXwX2bduvSQ5IsuojYLCyzI1BUFshkH6hIpwMikBUaHM7MLiJL2KMWg+nZQE
         rsUA==
X-Forwarded-Encrypted: i=1; AL+hErGzyDShr3qFCaTsddwp8VKTpX7cPYQEJNkQ8j1KoBJt8iC7uqCXOlyuPQ9pvqCM8ERBkiPGAWZd0/GbUyc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9be4YYE8gxYrMFeiJU32x+zsEDHQfDtIkd5aLhVItodFDlDE7z
	wby8C7/I3pGqDcLKezRpARoQeLrbzSFwUv7RFzQtVuK/UGVVvCZOXjwTeIKEegE0Lw==
X-Gm-Gg: AZFdTZc9O7C8fhnnVOJf/9JOU3iee9reZDlcRzxxVEJkkc29kVskZKwgQMONu1B9I/E
	p/tv+OPmxzM9kGQwv7WnJ+Ey5WhuqvaaGCtC4V6iStDkKHcQcZzb1InuIfaSy/UqLYNTbC0cF6l
	GpC0BHv2/AQUV2N1jip0zqkcmvxNLj3DuZiRTzA5bnXIhT2ZzKMeP11yI9KMVAwtBva9crS/3Ot
	38QzmecAVE6+PAZfUNWXb6/v/dZ+BU90ng0y3MgYqTP6veMwm7y+m/gFgTNP5p7LYw1pPQ3WFZt
	U8K6rW6BzdCyMO90PajIWX8fNjbigwTRf3louVpCXXWe01wojAfMmNFkUHgh4yHmaNb1tHbxDUo
	k1w8xYmTNzoqMCH2omS6tsobzfIqoEqlr3xzMkPfX18LymbDaFv50NpTAVuxs8yZooGtjQMAZui
	1WHRHJsRtbxKTOsQ+QDlHdjpyGHrg5id/Qt/y3d5G0abDBh+avBuFNLsqb5eJBjJ8hfWw/XQ26t
	mMtlCaVBlvRUDDZhy5eTIWFNpqTMjpLGOY9at9dqj15KLUU9vw5yRXm0en7ZwohUz29/BPoOfd8
	tbi3LYV7HIaS4fXMy32NjsTM+55/qQFKNOaqQ5spjS/Di/4NX2hoFg4R/X2OC71GHnvT1mVZGtx
	c0r8Cl0kAyuqE7H/cQrwZRTgRsy8MOoWJRkY26b2pTAzyo0iqPGHb3IXhFmAat2JUeijAAUMBUl
	deh7qN8aUEHca5w/1RPjbAp2eenpYeGjeo9pjeUujZ/uMW7OOlPikYv4cJRvvLYPMz+1i2hZC4I
	pjf2kaZO74DCuoJJhrhv3tmNSElbCo02Io5rD+8UoGA1yl3OPQfqBJLeyWdTWE5e71vg7x9ki/S
	fvo3IL5SikbRHEUAHGCHjw8sstAZiF9VsA==
X-Received: by 2002:a17:907:b053:20b0:c46:7645:86c with SMTP id a640c23a62f3a-c513acaf9dbmr1791537566b.47.1795975175400;
        Sun, 29 Nov 2026 09:59:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc1b40sm1074624966b.54.2026.11.29.09.59.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:59:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: varadarajan.narayanan@oss.qualcomm.com
Cc: andersson@kernel.org,
	konradybcio@kernel.org,
	mathieu.poirier@linaro.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	manikanta.mylavarapu@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	gokul.sriram.p@oss.qualcomm.com,
	george.moussalem@outlook.com,
	dmitry.baryshkov@oss.qualcomm.com
Subject: Re: [PATCH v14 3/9] remoteproc: qcom: add hexagon based WCSS secure PIL driver
Date: Sun, 29 Nov 2026 18:59:33 +0100
Message-ID: <20261129175933.2554643-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
References: <20260803-rproc-v14-0-a1f87b0b0ad2@oss.qualcomm.com> <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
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

On Mon, Aug 03, 2026 at 04:16:09PM +0530, Varadarajan Narayanan wrote:
> +#define Q6_WAIT_TIMEOUT			(5 * HZ)
[ ... ]
> +	ret = qcom_q6v5_wait_for_start(&wcss->q6, msecs_to_jiffies(Q6_WAIT_TIMEOUT));

Q6_WAIT_TIMEOUT is already in jiffies, and qcom_q6v5_wait_for_start()
hands its argument to wait_for_completion_timeout() as jiffies. Through
msecs_to_jiffies() the wait becomes 5 * HZ milliseconds: 5 s only with
HZ=1000, 0.5 s with HZ=100. qcom_q6v5_wcss.c passes 5 * HZ directly:

	ret = qcom_q6v5_wait_for_start(&wcss->q6v5, 5 * HZ);

so this one can drop the conversion:

	ret = qcom_q6v5_wait_for_start(&wcss->q6, Q6_WAIT_TIMEOUT);

Julius
