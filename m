Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520766;
	b=wms5LR068/BEP85blbh60JDI5UpR100pqchyqYhHtAYeqrvq0KzfgZ1mqhsyQ8f2jomK
	 pGqkwn9xMz4ekG4VW3LDCdQ0bTa+/f1NyrjPlpWJhvHKjv6QG0Nrcd2B4MaRStwgG5pGm
	 zHt5W/PsetfDNQUp8EJSc/AJ3kfpFLrf+4cX2nQv9VKnUhpI7BYTKhCrI2E3K3339ucoW
	 JyYYmdmGlqbGaBsBCVwK/m7uOiLN5+QYNykAx6qELXCmIlNRU7pTg34qQ8Nwk6Fm5znPz
	 R/U2vEK1M7dqtkdwZyuvYTDL7Y2WVda68FyFF7tdZ8T0DzRIjPzCG2my1E9SIgsGYEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qPMK+YKX0ewnkzJ6aTSQEuSIArjFgW44mSRD35PMch8=;
	b=V4DgA32kUBjJLAtdPkspmqmEj2YO++CzjtTPxSetKZigUid2xIXTZVmiomUP3TCPKW1O
	 BG0RdZHuVf2YTOl00dIqI1amaZoUrsPzQl6mFYjZa1H+w2t0OpkS1r1KBnuh382ttEKiV
	 C9VTwqy05579mL60xSvLTh2Kfhdh2+d3Makqt9pJWNqtl1VO3uLcMEamlKAp7K+Vp7j/5
	 TNsJ02lHscQxPvUMRypF7FwyCbwOuSluvkZUjtW6BNj4XfxE7dIa7JWCt2G0YxzgfdFtN
	 ReE1NUd2zGHyeNsdmZdxcQpSf7i1XewUlEs1KulRfL+XrO4GToFxg9fcyl5cCXhHOuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=URlIYmY9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbxWWySb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11295606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 01:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11295606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=URlIYmY9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbxWWySb
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5Na4l54047898
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 01:32:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qPMK+YKX0ewnkzJ6aTSQEuSIArjFgW44mSRD35PMch8=; b=URlIYmY9dK5yx5NL
	huOQxvVDyaOeBfDS8YNZfT72htqfc+9doOjQhBGp4SVyhmcY6pYc+B9zrSi3G2HZ
	iAyNupYZ0H1w1DYV48w0ajZb2F7AELnJRna69TihjoV+DNFu+f+AuKvAfnsa9BbJ
	CZacmNxPIjrwEbe+hwZdmwaQlbyUBxYDS5c+fIEa9oPhAK99H+xDguhTrtmB3Sks
	bgKun7Id/fP96RhP/9YkR8iiKYJ59m87tr7j8yinD8cxArwTzxZtO06EaZeosiC0
	aGQ4dXURT77m9b93s6+HCtIl/PlvUmLrlH2B2pCR3Clny702vWo3QyPRvF/0P+un
	COHurw==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh2jj0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:32:45 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-6790b1d3bc9so3483576d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 17:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796520764; x=1797125564; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qPMK+YKX0ewnkzJ6aTSQEuSIArjFgW44mSRD35PMch8=;
        b=NbxWWySb4UHicZ7vJvevYWoifyKE0WPAH1S1lR+r2Httj8TiCgYCIPzB1tJ/+xJG9o
         4zln71y4jbvTZal1VqpBKzxnStGDT/+Cg/df+XTrclsIiT8k9aBJYcJtssXj03dI4o0N
         ziRnzVFExhMXBTYYpL0wfPIEaVVDK1ktKtgctu+l1gfb2ZxGOFWsOI0WRY9uCv5Fb7Zw
         nQTLvcoCZDcgX1/Tb9neqBoD3ADK8HKydbVplpUiOlBbf5S5Lpde5RFm955KF00srIk0
         9syoqNdtlj1tiiDoUSMprIYw7Plx+lydyt9/azZLJWkesJy7ZUjKKzJ+W47jXymjuu70
         qt2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796520764; x=1797125564;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qPMK+YKX0ewnkzJ6aTSQEuSIArjFgW44mSRD35PMch8=;
        b=kXZWBf1y8M0TKNreO+L7JBl7GOd0yoxuHDL38BQZF38kSENKjmB+NKKwFrHCQlulRK
         tLhnqcjZwfk3t2XA1ZPp93S3TGXEMRSnrlbMWq/g0gdu281xDE9+V7sEjnYiHwA4BgaN
         JyzMQLa/Da0w7UT8kGScUpFWuIHCHpXwTtGyteeCBdNwx3yWNosPyFgcVSjrOW2SNFAm
         SMCGEw50p54MfFWmc2kGU0oTrGRUFOcF4+VMO6olXSH3sNc4g2K8VIeksi6eKRpkJrKJ
         Mw7IPoZE1q5l2Il8DdUWvm5CrnDYQx0C8vG/uyjszDpvN6FNyEpdhBFvvsQtpwBSZOH/
         KApQ==
X-Forwarded-Encrypted: i=1; AL+hErEO+wiDBNnbj77yVJI98UZPwMnp9/K1nxG3P8+Sfy2l8RKgbwUr73o8q6jUMSFPbAn/wkabHqmfQldRPA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLTYA2eXCrTRONg1TMuZIqv/VZHl/UWAFodj04K1KwEes7p+oB
	ZffoFLh6fbcfqaJtnH9ojKRzso0im+Egzmj3DErU5IR7wl/Lso61w7Nbk+WFsDXsIar4iPNLB2Z
	hwwmMBk4O0sLTVf/I52SY7yc46vfenU2vvlRjNo49cQhhnDpByTqXedKm72O0Uh5xX8Y=
X-Gm-Gg: AZFdTZeout9Yw/LDucVDlvzcpcXNCah6CAXPBSJ+J6VjemTDI6zJTVScj/Y0AV/wD0N
	4pgwIaPrNSuMlgN0rmg5LjSsnkOAvM3KX9QGoUpTFFtUznmX2l+rRR9dbhhEPLnAkGR2qPozxxY
	voGt56m9lztH8KJi97Yiua0LuLw+hVVWPnRugG4GE3wx1wS9hMt8VpbA3+y2i1zNa2KxLGNjKrH
	xeltDtP5KEukhhJddU/pGZf1Tslf2T0s+YwS+rCVO31Vc8seaXjbsL12aw4/CufuBkT9BXxHuQB
	kTG4HlydX5eIK13vxL9Du4W91KHo9hctWYVbDL2umcIESdWCgQYiJGRTmd++FIh07WKnxIQCA0j
	wnz/OANxZBXPPqYXleaEZFDnYIucIrJzxWrYKWC/6Q/0xcd9J3r3p9bSiIWjUfUvkBqjvpTpg34
	qmpaxs4R2NuA==
X-Received: by 2002:a05:690e:bc5:b0:67d:99fc:2e48 with SMTP id 956f58d0204a3-67f6ec99763mr3185262d50.47.1796520764102;
        Sat, 05 Dec 2026 17:32:44 -0800 (PST)
X-Received: by 2002:a05:690e:bc5:b0:67d:99fc:2e48 with SMTP id 956f58d0204a3-67f6ec99763mr3185250d50.47.1796520763335;
        Sat, 05 Dec 2026 17:32:43 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd06396sm2930309d50.11.2026.12.05.17.32.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:32:43 -0800 (PST)
Date: Sat, 05 Dec 2026 20:32:40 -0500
Message-ID: <0c146852eaddf2754e1b0d3acd52e6f2.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Radim =?utf-8?b?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Samuel Holland <samuel.holland@sifive.com>,
        Andy Chiu <andybnac@gmail.com>, Zong Li <zong.li@sifive.com>,
        Charlie Jenkins <thecharlesjenkins@gmail.com>,
        Andy Chiu <tchiu@tenstorrent.com>
Subject: Re: [PATCH v2 6/6] riscv: hwprobe: Report SiFive vector extensions
 only when available
In-Reply-To: <20261110175048.82208-7-radim.krcmar@oss.qualcomm.com>
References: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
 <20261110175048.82208-7-radim.krcmar@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwNSBTYWx0ZWRfX2lzfUmOoZ+bu
 EBtucPIIlq3ymldQkHRPhrqJbyVzJh5jUDqX5w2iCAAGn0e05GUyMBytcWLJZBMuctwXH+wDVFf
 G42b0gOdIQwWzUOXAx0IN7UkwRoijGUDoL0cRhC21SkQ5k+js6JRffGalbQPkIB0euJXpNVfiz4
 ZuyaFVX4L3rKQnRywtj2IaIQP8dNmZGHbIHYIygWO0bjK9riH8xJkcgcUk2X7f9HoO61U8ntwIP
 WB7xIb2OX+EAfcKDJ+I3nXs98klY3G9O1lKu0AuJ7OOMmEvqjbMA7NGdXGjJ5WsZt+xX3T2Uo3C
 /9a7T4RYi703CxCG2Hj9YY4w+jPH6VKJxzKUEsbeiHU2Ye/B9NGD//SiaWrfNDr6Todrv1A/bQU
 8hTIVd8PkA+dlfqSyTqQqxzrPny9g0hPGNbzLQkRdO1Sg16GsCfIxP4pw7hpNciBd7CDaIS0Ubn
 L5vKZ6PrsWY+pVmPhMw==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b14bb3d cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=t9496tuAAAAA:8 a=EUspDBNiAAAA:8 a=yKTjZOk7vXKTgSIRYZQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22 a=4wQ91nGE5lQcD7eh5OX0:22
X-Proofpoint-ORIG-GUID: 8BcHgJ9B9yRILOS3SyXLe2QVL6YV2vOJ
X-Proofpoint-GUID: 8BcHgJ9B9yRILOS3SyXLe2QVL6YV2vOJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwNSBTYWx0ZWRfX9EcmRKT6K6O4
 AUjQcVyYfyvD5EWZ+5sLofukctQNwrjjjaXo88AK5gSEs8cOuyF28En0WmxffVHgcMEJMtIoiyv
 b9TmpXJlbdIflUYxJnHGB9ZyGa7xwmI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060005

On Tue, 10 Nov 2026 18:50:48 +0100, Radim Krčmář wrote:
> User-mode use of the SiFive vector extensions requires non-Off
> sstatus.VS, which we set only when has_vector() (Zve32x on all harts).
> Xsfvfnrclipxfqf and Xsfvfwmaccqqq also execute floating-point
> instructions, which additionally require non-Off sstatus.FS and hence
> has_fpu() (D on all harts).
>
> hwprobe currently reports the extensions from the per-hart ISA bitmaps
> alone, so it can advertise extensions that are always disabled in
> user-mode.  Report correct environment to user-mode.
>
> Fixes: 1a6274f03534 ("riscv: hwprobe: Add SiFive vendor extension support and probe for xsfqmaccdod and xsfqmaccqoq")
> Fixes: 1d91224394c9 ("riscv: hwprobe: Add SiFive xsfvfnrclipxfqf vendor extension")
> Fixes: d9669e33c8fa ("riscv: hwprobe: Add SiFive xsfvfwmaccqqq vendor extension")
> Reviewed-by: Andy Chiu <tchiu@tenstorrent.com>
> Signed-off-by: Radim Krčmář <radim.krcmar@oss.qualcomm.com>

Reviewed-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
