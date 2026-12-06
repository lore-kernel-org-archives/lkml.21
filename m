Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520754;
	b=oeWw+kS2GyUY9cVYUvL4Dv8l+IsMLNcHWwZIbdoNqLHaIgNtWIh0dteRCIb+kPJZVmxz
	 7UGPE3WtqDVG+QytEFRaJCy9dYJ/PNs89Opi1AogaCKRMv7LommofaaA/oDPYEu8iDz4+
	 CUjL9TW1US0djAou9FkwBIJ/epv+SgG9R4B5GjCypRkIxdr7+NI5P04Hd9uIhCx/15oYk
	 +sv0KUkALck5z2/SRHOp0grIOxGt8yOsDwiPn0XS6miPQ8kmWDiPQgV4axwSi75EZrcGy
	 Fbh4Gwp6EMwDOQW8ZVq/N3u5dU+lEnk53MYmBsNegyf4XLjgYeQIqlv6KurFGqfWCvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520754;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6vIsP74U6qtv5atAjIVl4ft2OoA/jmM0FRU40Z3SJpk=;
	b=WjKmxaKj1fKNdbcSBAKTCR+oypPIUrnuU4T2mpsgi/JtIOq5RfM3TEyIDAl7rKGaMWMm
	 nueb/XzWE7Na+I9U88bTZJg3s+gulq0dIxpH9k9yrEbREtvjZNv3FC6f1U4ws/PzDu5UX
	 6HsZdakVh7nTx1nbvL+Bv0QbaKoEtUpRzPk9LX+wlrK4imX1tyKVIqboWLk8rNeRDjuoI
	 65NY+E1WN2BFB5mipclSoGCxHUA8IrKI93rPA0We3W00IVTlbc5gKF92Z0AGKVaM29IZm
	 ryE7zFAyHO0MrWOsTxDK7Rk0aAUtSrf7EokGeo9Peoj06CjmAXrUFQcY/TaURyfPgiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f1h+elBL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hqJYhIDp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD2F606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 01:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f1h+elBL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hqJYhIDp
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5NZvO41346074
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 01:32:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6vIsP74U6qtv5atAjIVl4ft2OoA/jmM0FRU40Z3SJpk=; b=f1h+elBLOsU+/Zqh
	9LSOJrjucao8TcBMbkAHWeAXnXpBEfq6XNacn3njmIheqT3Tf9/AbAowZDZFUA2P
	3oNdk5cycZtvANzFTo4kAYarRhxXDKCEDNkT4K+cSASc3gNqXFYFW6phCVVvySsw
	OoR99q0+Y1fWztBmH5WdEZKhfkB6ELVtrTXy8FJitpqB9jXuhEFZ3f0nt/yhe5yK
	PDcX8FpKMHheEMeRgsex/aPajOMJmcMMHJKIR+eI14/Sf2G1Cj8qYnJ21+2i0Ie7
	q5akGjK1H0EdiYLwy86289g2J/hIBN+dtJ+uTKeSpDh3WQuthynBCGRnrNgg8yon
	6hC0XA==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshjgam-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:32:32 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67dabc6d5dfso3837395d50.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 17:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796520752; x=1797125552; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6vIsP74U6qtv5atAjIVl4ft2OoA/jmM0FRU40Z3SJpk=;
        b=hqJYhIDpQgrVCG5GTkHFfQxDz/5XHjYvuqiHjr4QpVCRjleQ+L7U0i1XP31QdrNMAc
         Tnu3AqYmJV2lG+5dhxtLr1CZbIyormjeMkJdFBVw54mv1L6pWaPqJ1q4XdOOTjFIHZe4
         c9jpPLMIxu9Q/uZ210Jw4LeyttmyY91iRI5cj2pK+LIB0tvoq334SFyZ58zW4QExqsM9
         p4VLe5E4h9xrQV9cV1QrNDmbygdISvmDBhkB2qivt8cBJkasmTG/R4sh2oa/FPRmMrVO
         uG89f23xqF9Aiu+lYnBLd16QYOID7Ssxc3D0UdJDoSqkW8B7YmDShyTyhf6wuXfrpeBs
         Jfnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796520752; x=1797125552;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6vIsP74U6qtv5atAjIVl4ft2OoA/jmM0FRU40Z3SJpk=;
        b=jt6qa05pjQxeok6jXDTOcYR7nAcDLAwlT6D85UpgQYEK+NkJ47Uu45w2pcGwANr/Ha
         MTKo4F7JubG+eO06jSDWd+D1fo0DAIYB/sfQYWV47csrrX98EMhXf+i9LDU02BFajzsy
         sc8SpWEXW+2ZQNGVn5vI7UO8CUzyK2DeDb+ZY4bybxVCvND1FjzxRnJd/v/mQPbA24mH
         tAl03FmawQYA/o58kqScdjZqARrZkSv1OKm/cX6C3+nBIfb1irQKY2LKQHqlgHzABlrX
         vojF+r8n4YUVdMkHvPvRrE4il62l+Zrg4i4hzHKHdT6KXqGO8inW3DnRgu4qI8HG6vaF
         zW0w==
X-Forwarded-Encrypted: i=1; AL+hErEhFNfFcj5HDPHGei5YX86nHaVn2bs8gF7cic5OK4qzMeaFwjW2caQHC7GqinHEMKJKkIOCr0rtZ6jyIDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw53/3tANBoOE83l5a7s3r12I+xKvQ3yX6Wr1GXwLFp1LliNmL
	11Beyo7Kq8lKw4p+LWtTfnEx0UjzcXjtTldnxYJobo1df6B/PfXcc2H0nO68rGhXrtuv0bteioL
	Ddk07vDJ/91mLpbBgIqOQ8RzJxlLAo1qxC/47psdbuB6Zp5f5vVJL7xDjiInGr83PgF4=
X-Gm-Gg: AZFdTZdVsdBDFK/irQhTVNwWUwNvirePf8IXHPhMear14v+g1KF2nPLHbI6J4/G+HxF
	ZJydciFwyD19poXcck1gV3bjvZh1ZhMu4GDtRNC8cS4qJrTu8AaWgkWGGgOT/JUqNWVnHQdbfco
	cp5USJ/L3wbER+skTNDptdK8P/yy9OWF6RHjtuh2i5dSxmCjXLJAsecHM8AMBY97Fax5q83zytp
	lPDkgX0iKQgxrUguNnwij3m7gSp3N4cPWEAGLaIHH9njQ0ibwhY1onmraLmLyll5I2+pceXq5NN
	uioAUF+GN6BRP8tKSu5lvutDEPzV50QVb67o7vu3+v5nmEBsvZwfvmF9BCQ7vnHYXq0hSw9+4Gw
	DIUVTEJib3sfEcEJfRYNpR3vDgBQXUWZIqa7r/ZW9vZ6iytyhZSc+LQtbLKspjNjseZwKMjayGO
	8WghP6cwo8+A==
X-Received: by 2002:a05:690e:130c:b0:67e:d925:f5a6 with SMTP id 956f58d0204a3-67f6ec5b373mr3115439d50.33.1796520751971;
        Sat, 05 Dec 2026 17:32:31 -0800 (PST)
X-Received: by 2002:a05:690e:130c:b0:67e:d925:f5a6 with SMTP id 956f58d0204a3-67f6ec5b373mr3115426d50.33.1796520751275;
        Sat, 05 Dec 2026 17:32:31 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2afc5sm2788445d50.19.2026.12.05.17.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:32:30 -0800 (PST)
Date: Sat, 05 Dec 2026 20:32:26 -0500
Message-ID: <3445c6046bb0ba8ce225f8ccd52fd204.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Radim =?utf-8?b?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Samuel Holland <samuel.holland@sifive.com>,
        Andy Chiu <andybnac@gmail.com>, Zong Li <zong.li@sifive.com>,
        Charlie Jenkins <thecharlesjenkins@gmail.com>,
        Andy Chiu <tchiu@tenstorrent.com>
Subject:
 Re: [PATCH v2 5/6] riscv: hwprobe: Report XTheadVector only when available
In-Reply-To: <20261110175048.82208-6-radim.krcmar@oss.qualcomm.com>
References: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
 <20261110175048.82208-6-radim.krcmar@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwNSBTYWx0ZWRfX8SUEK3VqE87o
 gd381XM8jnKpEhC7k7VpoRrjMfFt9FnxKXRZkdQkxxa86dnq5SjgJMs4s3TmwdG5BtLPR3O2S2F
 Svji44XW1r/fn+EKAdUP6tOcIdKD6ac=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwNSBTYWx0ZWRfX8w5Vrd5v+MrK
 lWmedq64rIY7ywQM5Tt7OUkatupWQcoX3qA/1VhojVh59X2vhoIioSeBO5cq9sGP3jDZlgxlZZd
 N11MS5nLMwzTYyzXkbgxZZaOOqbTmD/ZQDo6oa4MsSkSOib7X29L2hdF3ymjN5qSfTCEcgg8N7A
 FfezwJpSKtgIuCKfQHyx7je6wcbmzgJx+UkoywUStx384BNtnp9RxofNMwZXMO6aOlxfTYE4SSt
 T3YYeTNTjD4I3mun8exf4IqvANc2FVLNIiUnlIO+S6lm4aIkpRrkZPAohNfFpLoEwOm4bJX3CZd
 xFMisz7WJ/NI5YNNpKsYC3OwMaVDmXICCbeVDZ30KPz0fuQz1e4Lwy9ibtiP1JjlhCtDT7YxpgD
 1p0sIb5Z+IreVJgVxrC/E8x9oEaOF2JKPCGsYBWZRVF1c1Z9xcmCb+8MxE6pxV6yWYiuLAGe3Cf
 GlB+n7LFJI6RW9706TA==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b14bb30 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=t9496tuAAAAA:8 a=EUspDBNiAAAA:8 a=dPE2jY588YNDLkUElm8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22 a=4wQ91nGE5lQcD7eh5OX0:22
X-Proofpoint-ORIG-GUID: Sr2nzLVbOTdbznJ9n1xumwI4E8X4jmRq
X-Proofpoint-GUID: Sr2nzLVbOTdbznJ9n1xumwI4E8X4jmRq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060005

On Tue, 10 Nov 2026 18:50:47 +0100, Radim Krčmář wrote:
> User-mode use of XTheadVector requires non-Off sstatus.VS, which we set
> only when has_xtheadvector() (XTheadVector on all harts).
> XTheadVector also bundles operations with floating state, which
> additionally requires non-Off sstatus.FS and hence has_fpu() (D on all
> harts).
>
> hwprobe currently reports XTheadVector from the per-hart ISA bitmaps
> alone, so it can advertise XTheadVector when always disabled in
> user-mode.  Report correct environment to user-mode.
>
> Fixes: a5ea53da65c5 ("riscv: hwprobe: Add thead vendor extension probing")
> Reviewed-by: Andy Chiu <tchiu@tenstorrent.com>
> Signed-off-by: Radim Krčmář <radim.krcmar@oss.qualcomm.com>

Reviewed-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
