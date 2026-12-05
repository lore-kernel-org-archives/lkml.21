Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513567;
	b=rUZqNzOiijeBwwPJqfwWfLjbryrwFCYYue9olzAFp7ky/enq1NK7baa+vq6DaWAPu9O4
	 STlxVijEHR3obQ2T8nNyJxj+PnzoSDnIqnox5nBtEXULu8AjWSZuk3HHN11/QlLB5NptW
	 ePbFestPa0H1BXAtc55Q5YjhR7yerv06LJNvTu7xobwPQU4Msx5YVyBy7js5ebOIfXUEB
	 njh0YI4M2AiZRluCa+Q1bATl+kUW8shUaIAFBYed0bPzZzrhQhdXkm99w7JVeyphuV/Uq
	 pC+JHlhFRwqcpMVopbEf64Z1KV2W321Rxizc5Fkd/M7bifsX8FXsJsmjHl1nYhXpdTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=CvP0iPN7rDcOOKP954kyoU09rGgalw+Qi4KZZoxmxiA=;
	b=IBirFP8QVpk1gcnMErkgOzUbLBNbSgzzAfkHQotTL73RFZh0kOrpmq8EOxd1R/95c7h4
	 HNGWXfICFZAVHP3XiCK5cFwKvSW+3E3WETo5sXvqeWG5g/m5pHs/z+TlCaSgQqtijxpHU
	 Fo1U37X0YvSaWavWSBJWWddVVjdFNwuRL7bkxJD9RY/MCXUAfx9kOwRz8ICdn199G71L+
	 E/2BfCtjg11D6Pxm8mBNHDOQv+5yuirzTmCD8xuH0ZPD04BRGFxW8EtYlTqsxZV8Y/eE9
	 5XavUAT2s5NwUwyFc/kK0YAFN7nk5zy85BWQEG9q3xq4jBF9/NZko8Yd+fiOuaOSF8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugYeWfd2;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20405606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 23:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20405606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugYeWfd2
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cc758830601so1665015a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 15:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796513566; x=1797118366; darn=vger.kernel.org;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CvP0iPN7rDcOOKP954kyoU09rGgalw+Qi4KZZoxmxiA=;
        b=ugYeWfd2g6V8fW56SVIbl8R8QEtK8JsRb6jCxcrPcHUvG34tpc3BprL3JYZM/rCrjD
         tSRUJ9DPyaHwyuZWeUA4SCpfRiD3yO/1WPtA6knnRbdc8EEyGB2QTmMOTX/YEi98jvzA
         KBHJzDW79KcaCYIJMf0Eorl1wtMPyVYa76kI46mX6E31Lx2xzS2QFra4874EkVqWidlI
         CoRW8ncS58ljouHCT8L3057p0Wfrm5OiFhkRAK3YuygiRujDAiE+s+mb0uHHRv2341kO
         y4scvcfPzL64R47W8zoIdVDhL9vp1J2YT02aGOJtVpNlzn10su13We/fS2K/S/ykFpSV
         D+Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513566; x=1797118366;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CvP0iPN7rDcOOKP954kyoU09rGgalw+Qi4KZZoxmxiA=;
        b=mAzU4v1xk5yQR0jniQP2wkLOPdrsmJueHJ1TDnib/kIbMPDlCLv3qAzqfVAjuUCK0d
         B57rtwbKGYt19SndrlBDmtZTPdB6uKjtR1zHjJssHdVL7323eftPDBzVZZysnh2sYyJ+
         QIPzlhH+YuUQMSDyLQbnt7mrphvgvfcmfSuu4YP2CipiE5AT2RtdNlzdDW+jVnX9baY8
         dqRLSa2VZO7eVAueMFjFlFL6DFbFB+1U4dsbsTEV8/sWbMyuRn05JwrgJdqFKvnMnYCi
         PChnYzPNJ7n15EsPAx9T2qoPNP5klDwO3mqdwv1ihI3xKAbyPVCJypD3iy+kBk0oiEp8
         mGDQ==
X-Forwarded-Encrypted: i=1; AL+hErEhwPfT39EQBQyF6WvrNad2paFOUdiTLGZ8QMEZsr9TWIhjzR31+97PAUthewbhIZy/gMhQe2TpSZAEd2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGgwsei8otk8TU9dTwSokkWplc2HnWshnM+EVcGT+Zv2z5nqOO
	Y1FTX/sqDmt3SKiVxFTXHL5O0Vq42zB1CNpvAMRlFNrvBfY8dkYlr+E1
X-Gm-Gg: AZFdTZf6DwwD1SUAbZyOvXnGe7inuedA2mzN1XQKhOwJRG70JsAlNGpEZ/zBOkWzcJR
	PxCv66gcU95kdHOkQ/S5H1G+vY8Xu0cAyYgyJH0dFgdDjOFOKXDhGXrNAisQlvaja0/8eoIx+s3
	wbza0iNL1y40h/Jh8cIqrro65zwPO3NQ3oh/j+1CDiRAOBg9AuStfJvJ896GzCXzJxmcsn34/ZR
	F+vuywRDggMZ/rMusq8W/47jIZd+SKbsl/KLsOyCvlTAMg+nMI7bd021WVuPJOLoAowOhvY0nYL
	401XrhmlzYTWdtk368to7H8Q+1xCrh7l6cStwuHoVwgUmNfGnGy8gZ3fN3OF7GvIGHZ3Q96M+It
	566SqorYjR8mbUsB7mFbHzEcSrtdz1zAzzjxGEu55ub1qWRQt+c00jYuNVnWA8l8FYqZv2z7oPs
	6varWDiMJ6YlaNu/8NHlDnUqXJqJFupp3Szz6qyEWvffDUpxlhm51723ziRx2yCmi4q9gpEprsN
	w95ExK/dSCZ+bAjpsjQlE3hean0vYW68OCd0z9Sk1KMC64q6975FOZbaw8RMNGj4uf0MPNoGKuU
	F2nxwrYBch/IzpATdaj+yb116oba22VOu6vhlCq8X3EmvkKCjrhcjcjKUgw2kwzD24QPgF3QcF4
	DtElSArnFt2sVZm9G+g==
X-Received: by 2002:a17:90b:33c4:b0:3b4:a6ab:b841 with SMTP id 98e67ed59e1d1-3b5e0672658mr6075044a91.32.1796513566520;
        Sat, 05 Dec 2026 15:32:46 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1b2:7178:4a34:8170:1f5d:d8ac])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b616632796sm3124422a91.1.2026.12.05.15.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:32:46 -0800 (PST)
Date: Sun, 06 Dec 2026 06:32:40 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Steve Meek <stevemeek82@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Jeffrey Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst
 mode for Quectel RM500Q-AE
Message-ID: <20261205233240.sk88R%mhudan21@gmail.com>
In-Reply-To: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
User-Agent: mail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

A reply I sent a couple of hours ago left my mailer without In-Reply-To,
so it reached the list outside this thread. For the archive, it is at:

  Message-ID: <20261205232510.MxJpT%mhudan21@gmail.com>
  https://lore.kernel.org/mhi/20261205232510.MxJpT%25mhudan21@gmail.com/

In short: the same downlink stall signature on a second IPQ5018 board, an
RG520N-EB on the generic modem_qcom_v1 table, where enlarging the IP_HW0
rings to 512 removed it with burst mode left enabled - and where debugfs
at the stall showed the doorbell had been rung and did cover the queued
buffers (wp ahead of rp, db >= wp), which does not match a cleared
db_mode. I could not reproduce the stall with the deeper ring either way,
so that board cannot separate the two mechanisms, and its link only ever
reached 25-35 Mbps. The untried combination, if you want it run, is a
128-entry ring with burst mode disabled.

Sorry for the stray mail.

Thanks,
Muhammad Huda Nugroho
