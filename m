Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079960;
	b=N2GrsdAqP5CvDE5IrPvlfTkSNc1hy7E4aOjnY+/9D+g6lf/kLq/3jBHIXSpREWuvn7fF
	 cUOuCcZnv3ONE7ikx7i5urfSjw65WqvBMfxNaw4wpqr76Rm1RF/ZIh9xB06Qj0BrVBgMy
	 yVZ4G87c7FkADu6igCoYqntsG4u8jrjsdpC0SAG8xqbukZHoPTMoPeUbydaCIUDNxqJOd
	 taN4YTZkYIvWPeDnodMADZfvEUz3pU1dRIQWNAoVULkEQH9xY8hojeNhnFefDMG5818iE
	 r6oB/bNGclzJjKSKs9dI1uC/BZGJYj92wOKNR/BsLNp7/nTa1mRr67/NXwkJGW+ESxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l6rdTP8cutXUOoW2DrQDQbWK+gE3c6rK9Ip7EQmP/m4=;
	b=lcI7b5dhyvJbu21JmNba7s7IGPLz5pfJfYjizTuzRUkZHs7ZwtmBS0RGc8iSiOQEz/au
	 rs0F3snM6leFMLHcLxIRpajZEx3VLcnL6D2T3Prv9WDUit6W956WkITz2jp87yNrbZn+b
	 +Qh8Ebur6XbcFpjVeij56rLIftT28Asd20Vjs7snv055zAc8LF2D0d8vV9KWJRK2g8haK
	 hz7/gJFO6Vn04pftVg1jRTuxhAHkw4mN+6Vcf6rrwMabb/t5QuV5YKM5PUo+RU7l+zJCy
	 s7RfrfIl6uDOez/fqRUNANz/LSbxBy5Kk6NDAXOcDs1PR7y3jOTU/OmgJLjGZlwd45Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwERcHbx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V+iOAaeQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18118606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18118606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwERcHbx;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V+iOAaeQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1aJdG3212619
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:39:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=l6rdTP8cutX
	UOoW2DrQDQbWK+gE3c6rK9Ip7EQmP/m4=; b=XwERcHbxSal0ffcUagTh8tmrPyq
	Z2v6dC6eJ9/bP4tQ5yiMdYDQxPcuVNU7jmIY7vl8GGsv9+8+cjve/RPiqKN5RG9Y
	MULvSXMc0rVtT/dWt1/LLbEgihSsYqf9zs7DiaNilwn1nDdPozU7UcTuXn7in69H
	I+ay1FXT7NlWWejsNy4dJxlEQ1aArVa3Ot09aaIFGL+VWP5fbIIIamlwN8vfD6O8
	HLLqrNhvGyPSGBUVynm7v1bU3f3xCb9obyvkMRnjIgo6epYXnZXwHZN8uslm1kUZ
	p2LKmuGlzYwH2/S/FnJLk9bL/DKkd/iftGdAZY4Ne//PAIjaOEc+orDCLDg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbct0bs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:39:13 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2560f4971so1297220b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798079953; x=1798684753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6rdTP8cutXUOoW2DrQDQbWK+gE3c6rK9Ip7EQmP/m4=;
        b=V+iOAaeQi0lHvWCWHjNxXZen6hH7n2SkJtO98K+ubuJ4ikm79GEl82tlrJELzXJ2CN
         /emSY5oHSJ0Jtj3bQtftd9aEsi5pH0lux8XhK1hIjK6w+RqvF5AtFUJGO5TA7b7qIr3Z
         kEQ0J+8jU0y9OMjV65UlSOR0633JBpKdIDeWQmH6V6JPCQ0hi6U62k4Vqd9mpNWLbxWR
         x8gy/nhW+UhMhY536qDKa4fIfVyACTrHNrcXAYV/qMr6ulqKI38bB/XjRj8PvUTj5tc6
         68plKiHyPLqoYX0klV8CvBdk+oN37j6/Jv+8ZZNI8u4yoZ+gPllJHKMuEfrvxC2HAFP8
         JZww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798079953; x=1798684753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l6rdTP8cutXUOoW2DrQDQbWK+gE3c6rK9Ip7EQmP/m4=;
        b=UgP6UWLNrF1j93WbrDoYDadm6BABkxGDHhObXE1/5ExNrMPmd/oojWHeFvLXe/AZVE
         DhcSeD3A7QpqecGyUZW2LhOrgbq2rz0sIMog5FiXsGLe9LYsK5d/Sbsxu7u0gbi3aven
         lvCkgic0Rg6/o3MzZMfglU6RLy6dgT249flX0nTuxNC8EUWSAuyO0e3idWL1Acni4w0X
         TrdqmmnLKJLzDrx91DWce9lSoOcNwSZd9ZXLAjFq3mSN+4+B6TO3ArNFuPCo3Ma/j98g
         1bE/DU6BezLwb0hB6lgekR47/wFOuSBJ6oJnzSu4e1BOx9ovTVfy41tu6iz1Cbb7bg9d
         E5mg==
X-Forwarded-Encrypted: i=1; AL+hErFaVi5akzY2YjSwcP1cSdGGIn4koPJJFaARXN18/FC2J3YdW28GOPR6an4B6PRc9tjV0vsY620B1scotDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmO7+FWm/ehx2JWB/w597FNvCr9zwa44P6RO+yTHe73UsI9YEr
	5UcZjrOABxbYNYMmGopTWOASKqTLvNfEZyV/7kcRErXYxIN+J2YNhlEOEpCHokt3CB+2usK0lCa
	0h5OyFe/l8s0CfKGcDjhKJ8T7K3OLUA1gNDmtzzTeDwc/zrOk2htdchJ4k7CLunOF4Co=
X-Gm-Gg: AZFdTZcn/PfLBR+ZXcml+BgIAoycNlbGEPAVytESUPGyTdz2b48K0/1wkgrfItv7jl9
	v7omd/HBaMqPYP1s31voG9CTvWjs6/W1C5E2F+TOLyr6+fMxzQxifW733UXyOzUfB4MYGUFbwOw
	yEC4qDQB3tb1FSWBkIiF4CvsiP8H/GNJfT1AfScpvMSGz2yMFNXsCMI/o/wFmg++3gSb/xsVOfr
	q3vDbexGVcvDb7jE15i6LM4JMaMA5JgCWY0Sp/vlhM7q8iyIzn95d1DhqLhcRZZ4wAqEB8CS74x
	P06P2eeei/2TmRV++fI0archEp9FMM0AW06OO2XQxWry7E+3HR6prG/JadZhmIL14QnlHsyagSo
	4LJWRV4zZhXP2w1zZXTZdR/m2toiiTPXglAqRFjCsfYrK6eu1QtVheR1HDZm3P/MlSw4vaE+2k+
	03XxM=
X-Received: by 2002:a05:6a00:928b:b0:8e1:f0fa:c6a7 with SMTP id d2e1a72fcca58-8f274c10113mr6558742b3a.8.1798079952851;
        Wed, 23 Dec 2026 18:39:12 -0800 (PST)
X-Received: by 2002:a05:6a00:928b:b0:8e1:f0fa:c6a7 with SMTP id d2e1a72fcca58-8f274c10113mr6558717b3a.8.1798079952353;
        Wed, 23 Dec 2026 18:39:12 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm12043165b3a.25.2026.12.23.18.39.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:39:11 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Yan Junzhe <yan_kernel@163.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Jizhou Tong <fqwqf@fqwqf.xyz>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: wcd-common: skip the IRQ status read without a regmap
Date: Thu, 24 Dec 2026 10:39:01 +0800
Message-ID: <20261224023902.952642-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212-wcd938x-rx-irq-followup-v1-1-11f5c9ed3365@163.com>
References: <20261212-wcd938x-rx-irq-followup-v1-1-11f5c9ed3365@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMCBTYWx0ZWRfXwzaCKhedqvMS
 BVH3Vlq0CNCS1+bo4AaPGg1jY7HM5GpyY2kjK7weDsGi7GSUL5/cPdPM6o/x/qb7i/TX4KQOdZc
 w75lxLTCIDFLTacX7p/fzoBjPOZpvXA=
X-Proofpoint-ORIG-GUID: n3Doy6ZXe--GBjJgda9C-9KQN-ORDy65
X-Proofpoint-GUID: n3Doy6ZXe--GBjJgda9C-9KQN-ORDy65
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2c85d1 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=CCeURvB_Bs7XSXIIBzkA:9
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMCBTYWx0ZWRfX+Y6tvjcZrng8
 ge3tjRQGIerIBkZTSPh7PuKsbFwC6r0UnxfACba77muBT5mBTNxJpk43DP4YE7PHlOWQEmJPvrB
 Hpbyiq7W9k2FMaUzyns7+RBVPOawqTV5fbqZd/LSB77Go4KvIuqra4ppZid6BlUP47ARdjRk/OD
 /+vDWaYOn3hIdfsorb4kVBeKhTgdxzrEFSeM9S63ComhPduauV5MkkuScqTK4O+wh4or08MTrZs
 k5KWF3X3oY3JKtWenmpv+yfuO3C1/M5wYWszETJih7s4lesbKE4D3hxasu8oFwG6e6X2GdYFOmW
 iAbb6rbM8FZn2gI2PIe/bWlJ9jhl2kfsn5H4QObQhjkwMIUmzOhgM5C/0e5ORf++KQlVg6A4GJg
 deWyE3lKWGhv7H7OIgU7+Xu+WuFxEzswcvIGBIa/l/BbdNNz5HQkxRpMcUefjXNnsjVu2N5d/kS
 xX/j2+tq60rGcgPhMdA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240010

On Sat, Dec 12, 2026 at 12:44:59PM +0800, Yan Junzhe wrote:
> Only the TX instance of the WCD937x, WCD938x, WCD939x and PM4125
> SoundWire codecs creates a regmap.  The RX instance shares the same
> slave ops, so an interrupt on RX reaches the first regmap_read() with a
> NULL map.

Hi Junzhe,

We hit this in CI on a Purwa (X1P42100) IoT EVK with v7.4-rc7, during
audio capture:

  wcd9380-codec sdw:2:0:0217:010d:00:4: Reached MAX_RETRY on port read
  Unable to handle kernel NULL pointer dereference at virtual address 00000000000001f4
  pc : regmap_read+0x18/0x80
  lr : wcd_interrupt_callback+0x90/0x108 [snd_soc_wcd_common]
  Call trace:
   regmap_read+0x18/0x80 (P)
   wcd_interrupt_callback+0x90/0x108 [snd_soc_wcd_common]
   wcd9380_interrupt_callback+0x2c/0x40 [snd_soc_wcd938x_sdw]
   sdw_handle_slave_status+0x644/0x1188 [soundwire_bus]
   qcom_swrm_irq_handler+0x534/0x630 [soundwire_qcom]

The board then stalls and gets reset, so it would be good to get this
fixed for stable too.

On the Sashiko review: the return value of .interrupt_callback() is
ignored by sdw_handle_slave_alerts(), so returning IRQ_HANDLED does not
hide anything. The missed-recheck concern is real though, since the
RX slave does raise SDW_SCP_INT1_IMPL_DEF (that is the only way to get
slave_notify for these codecs). Whether it matters depends on whether
the codec interrupt is also signalled through the TX slave, which I am
checking with our hardware team.

Are you planning to send a v2? If you don't have the time, I am happy
to pick this up, either rechecking the status through the TX regmap or
not enabling IMPL_DEF on the RX slave, depending on what the hardware
does, and keep you credited.

The NULL map dereference also predates 59aebbbb0b47, the original
wcd938x-sdw driver passed the RX instance's NULL regmap as well, so the
Fixes tag should probably point at 16572522aece ("ASoC: codecs:
wcd938x-sdw: add SoundWire driver").

Thanks,
Xin
