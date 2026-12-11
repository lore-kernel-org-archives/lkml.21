Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003288;
	b=aIe9DQv5hu/TrdYyXoQcpA18u64cjvJHejHeDV3WexTnYVQbw0+Z+NUKf4ZK7jV2+4gW
	 8lfsJHxgkmEg7Cfm5y9j1qlLTtdSBIb2SWuFU8eHxIaDAy5EaoH1TE1kVhnW/1mENt98A
	 AceX4zoJo8ALaPCWsdfPfTNLXoMEiVccKyrfgnCZYkpay/JPzpL4ZaCu8PIGBLnxedL+S
	 spDeOqQGN/AsqWNfB6IEHUKILPLOjS8XssxFhda5feJJY4SWhc6p/9Usfhh/gAmTTi+jz
	 edMdToDj6Vix0MhsOJ+ISmGm58BCSXe04U7AT4O52sIVfvIlndFX210o76J1zdYedzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003288;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p2NSKQliXQdsGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=;
	b=azMWHNxjRf1Vtn3fjS8q1N3OVcCKLBTT3Ih/ajpJi4I47ckPtoXv3YN9Gc3fn7J3big2
	 TPlZVlCkioS4lC6si8BmthGBgAK4RLeYnBmnEvyfHjjsTmQJ5FjNcjZwDG449wrnwWqjR
	 QC06As/XIuRITyHTj081+J5eEzswsuP3i4L5VUgM1VqYGCBgMoungFTaeB6VqoRHFrWB0
	 f7qiTQwSnq++bF19g+vtKwgDxP7ECYKVQ8j45XzCvdUYD6fMlfCDuuY3QaM3lJxqLSm+3
	 UojrHNahRWRhTSiW5ONmC3UJ0yQPWAvNa24dUOOMQZ3jWQVjj6gUY0kdnttbZth+b8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPIusHvK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTLwoi6e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36493606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36493606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPIusHvK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTLwoi6e
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEwFim1724421
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=p2NSKQliXQd
	sGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=; b=VPIusHvKKf4unbyzoMs6DjBK5vS
	7wbzK4PnBtktM/Z1QOPWgLYf5KTlsQetI5XEXS+Zc42dILMtMKCNJ70TJPRvRQ5Q
	FgO7IwRpxcI5gR47Sc1drTUbt6YQ3MMArMKRfmXinVjmmkWXf8GO+FsNmWvOASmu
	Dsp+ONp1VArWPJ77w6tikbZtLX8LsbW8nQPrdAp4moTh+eMKjWC8s421jSOnRbjn
	2QB2ql1wEjrIEynnyZb5IlzondjD5LX/gOrnP4nmHGKp/RAFh10Yr1SlSSiU2Sl/
	MNhpJVlUjGW7FU011X4LhS4c45QoQnr0fnYp7m/VY83k47LOPTRqqBS2SGg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpb0v4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:34:47 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so899003a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003286; x=1797608086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2NSKQliXQdsGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=;
        b=RTLwoi6eSJFXXh5hLB+spHN6rEvrWKQdKvKO6JSyFo2OxbqjhMh/5UZP4TqNW1rFlU
         rLJ5YC1ah6JHBKV/KFdP3aQoy3Z8+50giGOZIALQCXugMkHtyrv5dYqOtD5UK2fAQVZb
         EmgnKrr5JHeCfSjPRFUJyn9mCaYeXihaUDLe1//M3FKy3DIePoEIGhBIqS8lG4CqCq5I
         0rkyOpRdsiIWs5pFDhTY2KcoSHUfbb+Xs8TMGR7JgxzA0LRGV0rohERe8tnzHET7z+pV
         Utcpn5oeUgNRLjyS0Vr8vN9h3RRawZI8D87gSmrCZeNQ605yNgn0vKifjCUs5Xyb7gt5
         H2cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003286; x=1797608086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p2NSKQliXQdsGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=;
        b=nPB2ZrMF+bplMbTn079n3dH5oYLH8UJrZLU4OBcakT2gdEEbnIiLjDBTRO6R2lgQIm
         UeXGRHbwAxE0ON6phSSnMuPMlXcWNHRwu0c2EpSH8p3bS3j+OKd/yftnpv1B9ZfU81cT
         6Y6Tv07PorGj0qJa91FPP07p25I/taZYr3clzJXl9iu51E8fx0nklun9xm9vTd2x4Y7L
         h5Tu9l24m4OnoaBFvDm0OL8ZApNPBoJRfMZEgzkG9z6rR+lNZLnRCPnJfFSu2rVwIjnp
         a7akbHXLYkaabSlyO3hqoL72ZWi/y3xxZ1I3xrNOXh7aBqd/IIHKQ+PinJusT0+hpqxW
         lKZQ==
X-Forwarded-Encrypted: i=1; AL+hErE70/Ii7wm7uIQS/QqHexIOgroxxakaOoRXaneK4FJvkRKrTlhhKvwdREzm0mGWLEdGT4xbtKGIuXKrrgs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VwY2kIJ1UXGTpsKEGgdxcL9xBfbjHTrKP+jxx9c9/twduJCZe
	I8tIC2aTpTl50Z7rCtzPdGAFaU4ps4SzmxTEKOs6HS09/9HdvOrxgK5BpgYCj0k0pjkrU/SuL9y
	C7sIWGXn03kWGHr6cXZ6mmRveb1UCO0SgPGy350sYkgVhX6kVjVrMA6JJ/6ByqO7P56g=
X-Gm-Gg: AZFdTZcQ9o/Um+/njmJeENBdYu2iHiCwF/LvRHGNSFd711dQtac/Z/LOe6lv+C3uB8A
	ZLXsbS9jDKzl9M610G6IxWlhbHqaTJgV6nRfiPnSHRkWzOjAb7auax7IR8JbL0WVPX9ijeaQcay
	Zu70NQHycePyMV08N4D83qZKTqWC1+FLNYm5iVUrqDMWhwJGeyIsL9HpPAB5/MjLilY8zHlavbX
	yPCOtuzOTI/kXe6iu86YYRYh9Ls+fmSY7CnsiweT7dZjCgvZwGRgthG7Lkom4j0DoXlXk9+3vpj
	EFBLUgHheUx06JG6KKr7BHySWZ0prHrEV+ZNfiZ7ZgvHngysYagcRVIVFu5wBebx/sYLrIW4kW5
	zwQmdMyeIn6icA2cnAkIrKcyHA9Rcw7LtQBLVmCdw5hA6tHeui7KSpYlPXcDm662fL/9YlJ/ELP
	QDO0JL6VHz3/HqNU1vQOXt6Cd5K9wDZuj+VURt1prijWrAle5O7wxV2VU=
X-Received: by 2002:a05:6a20:c915:b0:3eb:4f29:e4b0 with SMTP id adf61e73a8af0-41f33cbb2f7mr3389849637.62.1797003285667;
        Fri, 11 Dec 2026 07:34:45 -0800 (PST)
X-Received: by 2002:a05:6a20:c915:b0:3eb:4f29:e4b0 with SMTP id adf61e73a8af0-41f33cbb2f7mr3389817637.62.1797003285208;
        Fri, 11 Dec 2026 07:34:45 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c72fe9sm1804975a12.13.2026.12.11.07.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:34:44 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] pinctrl: qcom: Add Seca TLMM support
Date: Fri, 11 Dec 2026 21:04:39 +0530
Message-ID: <20261211153439.1306248-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1795517583.git.yadu.mg@oss.qualcomm.com>
References: <cover.1795517583.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX9wt6V//sYMfE
 f0yIodxaDrn77TrS26gv6zzoJr/ZwQw+M2rUeyqR5F9EszMBZuxLHFiEYoIc3Y+IsbC8xitYC+s
 GC4nisl9+1v+uAVS9Li0s2dxSW6ZcgA=
X-Proofpoint-GUID: mSefcZL43417saWaGUXm5AETIzH-6HV_
X-Proofpoint-ORIG-GUID: mSefcZL43417saWaGUXm5AETIzH-6HV_
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c1817 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=yc9kpVLTWR7VttKJJ4EA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXzxGFlFNb3HdQ
 6Ojrdk9TYrbZxavzfS1owRowDU+BRst6ES5vz0/6Q9EvBLfzz0PMEeaMdWO/oNHDjRlquqV/bve
 EJQyVROF8b2KHLhQMZxrN19duI7RgMgvkPfHTrkW2yoTHcfNSH71BGAKELuI9e1L0seBxgbC2g+
 JmqXu6R2irO3ItlUkkP9K9R2biBpOxHf9e25wbUuSaFvlOj04Ny2u0msmbNwnRhYwphUGFQaux4
 p9bv8CaM6VxRzEnaLiuq4KzaYlo89lgZ3eYYrIByGvQt3agwdUJMWZ/Q5SjVO4v6+c/N3wyrZ1u
 kX0Qx29BZUqopcujEt1GaXrKByPsysRaTZsQwA1Fyc8pnrvRQMH41MWZ+LU8wH0K5onJw7/rwQ1
 p1qL4/1Vfdqvh92aJpGZ6BhxX2ne2Pk+3rA4vV5C8Z9uKzyXAN9bOSeQi0mY8PGXkP0RUW+lV7V
 6GJshNLkx7XRM6QjWUA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

Superseded by v2, which has been applied:
https://lore.kernel.org/r/cover.1796221003.git.yadu.mg@oss.qualcomm.com

Yadu
