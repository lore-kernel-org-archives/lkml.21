Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125665;
	b=L8xkFK9suRh5ZqJ9lNkTZE55z44G5u9i1mkpAdGPjIIbJsOyuLLpHj3v0sAYX5SRYtyD
	 vfpcCxKsCU3XfQ83jGNVAdmNfdDf5+B0hRgd25ox3NsSqP8nJSN1bUY8AWRGsdjyeiTfj
	 DMOQ1pL7Rlq6RKw0vcYG5HrFTvqScl8fZnGKm1eXeVLJk9Nds+NMO+5UPx//b0z0D3/lT
	 2qrtHoEmPyiblBgeX3r7GKYngnEUnSH/LFMe/OJGoxirKur7XAtcQi1OXQ1S5ANe2+oDE
	 AhBxKu+li47OHn5FvgYoJ59ea3J6PWSr0maJFEMOnPoq6Fpc2g2qdmDOklHa2HVtsRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=6Z6a9UjWqfUGYuWSu05fr4OR8+atuwEoubRdptWQtKI=;
	b=IRL4ein2QVriKJFGEoPGWnCY9L4nzoVV/Uhb9f7yYb3XVfPJv6XUY4GZOXP3b0WInPy2
	 FmtLGuyKhslDdmEvI7OKhI2gwkNvUIE/UjvcRlPPDynHbB9eRrXUx7J+44VkpazWhdoaQ
	 C4myAbyIZ1q/i9CojeBNhX370rRTQPU6b44jrq9/vasLMY4zW9TvLRK5dsetL9sEaHzU7
	 phdAKF9zu+vlDNaNxDO3HcYs2GpH/Cjogx35uoQIXcsseILu7+zF+OCXKr5zn3D38HBfq
	 3I2c5Dkr9mqsI01TMvxV7qx6sUkHh8oE+sbY56Uy5UtT1djBlMTOx/vsu1eyYCwneZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRRvvVzb;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E74606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E74606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRRvvVzb
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so7429494a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796125664; x=1796730464; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6Z6a9UjWqfUGYuWSu05fr4OR8+atuwEoubRdptWQtKI=;
        b=SRRvvVzbMTTQMgiEYKpul8pV4WBAnm2WgTISo9SDbQ3N51IRacH3dvHmq8atMpXpha
         F6UdppYESCJpOKVvR+HjbiwuwIGciDL+O0Ew2rb7ZeOPqkM4xpDzyPoTozhiERsaEQFq
         HrShbU3VrZ0NSQvZVxU/pL26TD/3IA9oM0zeG1FQPAeAKbVnaFx4w3S4w4IQ1volnihv
         Cvh1NMMTn4IwM0099aPuesc1TUKcBOO2AsrZ+ce+H1bda1tlY6jhqrXHcjVwlkGPsEU9
         1sAm/wdeZ276niULKlpvNsG8HNce4FN/uWodYnalZx8SiIlS6+EsQ7iqyRzpG4P51VTh
         PA7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125664; x=1796730464;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Z6a9UjWqfUGYuWSu05fr4OR8+atuwEoubRdptWQtKI=;
        b=puoWged5LHqla00qLJfHr2z2A6ThgAb7Ud+LfMdVtWhzaLl9bpqIBQbsFPEUHZCmpi
         ZCQns/vS4EJfE0OKsyfVZ5cehfdZaqpPbEf2bYGnneKPLRepoB4GunaBYWG1OYUcPiD5
         RxndOQX78DvDdw2HgV2zW2XwDA60/0bALPQ3pByV9Nz6hY95fhNC6gsq0uRbif+EsH6d
         7JeN7Kp/amIrWvN/FBKe+vWX5MlySTAaSIHLZ/JvlmEGCvSrQnQRkOKCkyGJ1owqDRAM
         rK5G2umNrLZ/zSfcP+xyUAACrM1Y9EO/q2KdYQZCGTNpBW2DpCn6bTFhC4G8Rxy+NH4r
         Io6g==
X-Forwarded-Encrypted: i=1; AL+hErGLBJD45yKZkjt4BmNmsKD5/MWSgl+rjmDxvTXTfek2fmuQEIUJqZCxMcMy3eLJkF3yz8KZvE1tJms2GuE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8diA3Rb8MEvFNlnqg3qKu3FUcELIVB5HmaTEqqLIsSMy9kzUGE
	Nwv9U//3AXFmNDzgECy1WgPmmQQ9cem0Tq9rIz6fStAhLYOzMgsM6z/c
X-Gm-Gg: AZFdTZc6G/rei+sCMQX2WEWDtESUnUshZpwiKPixmvy1B2VPO5/lsevvNWPwxOF+YkJ
	5CDV6EHEyyBOmilu6rKuv0Hmxq5aR0USladchf2zNoun+wPOKPmwEEffGTmfgkuEyl1e0pTS7Ou
	PjRt/WsDerEa4wCYYEzzB3b73kfLopEczoGLBV31luy+imx1bEXdsAY31iUUJww4dCdjJOBSGyU
	mD8FCmrhVuEx4qZNNBWmm0hkz+RDlJlj6EUnOSThCPbIbRtwPKo/ypkcdDgrP7ieE3IJYtp8FiL
	GPda1zg5h2KXeDh15IhVaPG23g9HcvUTx4J95kvxpGRhng7qWclQadI6C4PcwwOTGY+CwXiOVdI
	CnBK3zds6jb55GuEHhfxzx7nVe7UI/gTJ0OfDzHmYHIIwH/Xj6n9LyMiQF/EFe+zgkWeU/ZpQGO
	gl9u+4S9nWQ0GRupMrzoidt9SxczQfD8Z0dl0w9apD8NJHrgAxBLMXiaSuiUSfuMHOM7Op6c7Oa
	iVYiv0HZ1ZJJCdNlOcvElJop9DmVRFGv8dK5v5ecRemJamJ+M3H+h8ZgAEkW2WUeDlX+us4q4R8
	JlEHsN6StqE25AN218ROx8uFUE1PQ5E1qU3p8VVmk/pWKLM=
X-Received: by 2002:a17:903:607:b0:2f0:2c63:69b2 with SMTP id d9443c01a7336-2f03f17d1femr244634545ad.16.1796125664274;
        Tue, 01 Dec 2026 03:47:44 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120282sm179690105ad.59.2026.12.01.03.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:47:43 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: hch@infradead.org
Cc: linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, cem@kernel.org,
 djwong@kernel.org, kees@kernel.org,
 syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com, stable@vger.kernel.org
Subject: Re: [PATCH v2] xfs: fix slab-use-after-free in xrep_newbt_free()
Date: Tue, 01 Dec 2026 19:47:39 +0800
Message-ID: <179612565993.8180.4618957562824780414@gmail.com>
In-Reply-To: <aw6MR-oAfzOE5HTg@infradead.org>
References: <179594961807.35052.14164978078383342786@gmail.com>
 <aw6MR-oAfzOE5HTg@infradead.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

> So the condition here is not "is the file system shut down" but:
> did a defer_finish fail for this chain, and the logic needs to represent th=
at.

I see... Would `if (!list_empty(&sc->tp->t_dfops))` be the right check
here? Or should I add an explicit flag? That would make the change more
involved. I'll take another look.

Thanks,
Zheng
