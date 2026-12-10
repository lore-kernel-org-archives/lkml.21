Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898721;
	b=oy9daQl5jJc/gNSJ6PfcN5sdDM188VaKYCb69xo+ayYlkD4oYfC+JmspOEVsdB8s3VDG
	 e8tjRPhXF1jwxFOBiBTvXwKBS9yOjQT47LTHNuS9r56gSOo7c8NK5abT0mRreZc9bA4f0
	 KEJO/gbJU3Ugq2n57jyrcidcehLPL7aevoRHHBaW+D7Psnew1oleGGKe49tbmFjJ9kKx1
	 4gOPnkjDtzKF8+61XUGsCq2buZ3qg+x02T/uyL7dPb2VrGKlQxE1uBS6kazzVRKrC+uon
	 ywULkwUZKB5kSVTQ2tgXoRYE6wzhjQotNhIqzGiPBE/Ffqjz6uiwGdzDI16JOMZHrVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X5byt3vClgKo3Uo18++kZjxhn5Scvy53mdDxbW/Irt4=;
	b=gFuomU8CQA9rXUPOP8f7/NPCL7jCdPMUPiYsknVXSa4/9THrklcQaDlCv78HvXQQA9V0
	 v/ohB0PsOO3lGIUt23Ss30AFeJ8trLPzPbUpTQ7RKh4jbOCYev+mBKc/SR4W73TT7Twl6
	 Cjs/3XmnDezUZiCFNHKC7NB1X2zETeUjzkzLc95hPsKVU72DAft+unN8Ok0iI+111C1D6
	 xv7tenBl+rloTFHg2iLbFZwd417AdRySdhQQ8ozA99yEd76d0Ui/oxZ3M5wTIgp+gaPNJ
	 KEwMuc3hnOWiYMbPt3dd6QSXJGPTyVxIfyM5kZtTwPg5M1Pe0O0OnCQzKkBp+mApDuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Su2IKbB5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4lnKRYc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D52B606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D52B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Su2IKbB5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4lnKRYc
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OB6F3749388
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:31:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=X5byt3vClgKo3Uo18++kZjxh
	n5Scvy53mdDxbW/Irt4=; b=Su2IKbB5La4vO0Adb5yFcBT5N+L7+n7OL6rBvoGF
	0My1PwT5dNyy4i31aKX8hwRMgqNOchqO9rtgy1aZC7r8C3ZOdz8p4raZiq41XaW5
	yDKYWJsJxf6EsD91ZmzLCkj+Q5i3ZigS+52haWfSOObR4xtVmDhTD31z8VgBEK8z
	o7cEF7naGpyiY3Xd468aFTjR7c2gsxV+kAOUHYe/ifR+6MeTCUF1pQ1585MRaYWM
	bKyqefiM+jsnw/g9ZXRjdeKpuoJFJzk2T8uof2In18XvLdh1FnMFgle6Ym0WD+GH
	uvjFwnbl5/4ramvqUW3JFc6mJ0WgLFvJjfiXnTYzxBhW2Q==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpgq2j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:31:59 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db179783f3so401691137.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796898718; x=1797503518; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X5byt3vClgKo3Uo18++kZjxhn5Scvy53mdDxbW/Irt4=;
        b=J4lnKRYciJTRdLyvoqhZZ5EmlNaXAGYQvL9AfktB1yegeUwvo/6cEDLaO6YKWKE5bU
         NoM+dloxII4qLB4wo1iP1DsuUtIY1QhKKbIkxIkiWcI9Z9zJAmP1hHjlhEE7NmZ9vfJe
         iTVybN2w1IUZA9ulcufLYt442SzbrrtagBn47NjPn47LyUKdu8kDVqp60VXNxwmU77UK
         br3hTBDC+YQrpPtf9X/LXsaJxp4auK1sqbgs/EabF7AqOu7AzBnd5+ZFgHDUER3Y6Qzw
         dueS+NagA5yPpBobVsbStFcfyd8vDCORkakNL1CG4Ov9qA5XNkToDvMDXv5M3Xoxr4ml
         T4rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898718; x=1797503518;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5byt3vClgKo3Uo18++kZjxhn5Scvy53mdDxbW/Irt4=;
        b=maojIF8tBYVNMVB2uVYf69R2v+QWB5FpYE0fvQ8YGHeLoi+6JRHt2C2C9PRd+lod05
         M2MC+ziWadrewy4Qc1BK4e+z7Jck5XLGHSA+nF4KO+PujrnMvsTlt/1XXhodvs0cSim3
         nXc4/VDxnJyVpKt7LNcbChLn8FlrihK6qLWFqTgEVdIpKwCQVzoQ+DAJAqUiUubxjvxv
         KAcByjzfuyUzvKEznq7pzt1s0H3nFnNLWQIPJO3zQ6Fw770faT4CzZY98eUJwD1Hxud2
         TtStFuP14xds7exe1bv3Q1s/khrfGtfmHQcuyVrL6Lc4K0O7hxx7xQBphMHPcP+P5x5y
         xDKw==
X-Forwarded-Encrypted: i=1; AL+hErEFBoDkoKMdXzgU0mreyvFkeG+9O2/0+wYa7cfKUj6FXz307UAq2Tvjucm28PQSBkMUaaFrZTF5W28xTEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1erUmnt5OhZM3pa4fAXK04/dTr6CvGieM9MeHV7A/10uUQeDf
	MMcv/I7vJ+BfEikbGyozNRW9ySAYmsKVDrHKJlbs5cZrIlpVqMcGc+1w8CaJOaSjwm8xUgg8fd1
	VQMkvAZszE0WeI6BFURo1RZcO4eO8/jQdpRs+BFKcfvLxaauyqR2DO61osU1MQNrMU1g=
X-Gm-Gg: AZFdTZe3byU4vxCfsAI+0CR+y0HLFwP8vLIdnE6Lm6jeQGBOpCz4SeLHVjPXMJQNdBf
	32/vemqPQzm18RrgCNv3M9F2gBesyFbYVw9Mz6pcscLAe4ww6ztUkkRb2rP3e+FKAKyt/sKQ1iB
	mgJnkPiSZeoUXbxuW1HWub1cetLquh6lX53FCjg+gMU9QZY8N0IigAad9a9D2vuaffO7iwb0Iug
	xMJbroI4/3sjyx808NGjlRKi9f+Z3ye0DvHIWqlW72I2XQLcy9h4NHXrLI5Tu0AYke790ZUjIK/
	C4PhpRM9hVZLfk+Uoyn7zJhP9/3NLjIFLYQwFeSEcufta+IpeMtDBuQfFSCG5wKTwADgzHgh7pp
	1UpROfchfmWpWjoO+7tspveEFMEZi2XEoAzYUPID9gWs6Xdjpd0jRyWuGNl0Ymnt1V0TOaA==
X-Received: by 2002:a05:6102:6f09:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db48ac8f5amr2634300137.4.1796898718458;
        Thu, 10 Dec 2026 02:31:58 -0800 (PST)
X-Received: by 2002:a05:6102:6f09:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db48ac8f5amr2634273137.4.1796898717919;
        Thu, 10 Dec 2026 02:31:57 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1608sm12439048f8f.40.2026.12.10.02.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:31:57 -0800 (PST)
Date: Thu, 10 Dec 2026 11:31:55 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
        Pengfei Li <pengfei.li_1@nxp.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 10/10] thermal/drivers/imx91: Use
 pm_runtime_resume_and_get() in imx91_tmu_change_mode()
Message-ID: <axp_mymRyrg1-cyN@mai.linaro.org>
References: <20261203195529.3063246-1-lee@kernel.org>
 <20261203195529.3063246-11-lee@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203195529.3063246-11-lee@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfX2owuEQzJK5Qd
 pId49Cm+blCJK5DZii0KEXUz9eHs2o3452NCMUL/6YcdIJs8CtBMD5e4Fj8XIzUUiYT8KfsYOze
 8PXugPuvC+oPFq1pdWZGxaXcagDHInp3IkbL+4NvKq/Eh6KOrzSpN8ggCSVJ/Mi30Ugwi6FpL/u
 hGWsi5blB/e9mRo92HIPuBhML4CSKIEJCitlwiwYTuO+twcgXkSjTW3/2YXL/g7jUKR0rFkaCPI
 +FYKuroAssOTfGR010cFoR6Q1VI/m8XG0XGLxZXSrU5P+YkSLTuH8ERl+rtxBgCv3Tc5Itwv6YV
 a+F0c7daR0rgjAvB7sIc8MQ8m736Hck1KGdFrF3cwtjNtSdqk5soNPKu4stShDJj5y1+DrWeZBj
 VrEHfwHesKYsmFmt5P908vfOQRHobrNFm3wz9+DUW9ov/iMjQJBxnXqX8quUut6E9g3stNUGIzt
 /41eGljyDJPAG2xyIIQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfXxfYXeNFy7/ji
 yWoDzkQP1q3z4QLY94nOgq3ArDuhYETbnYg696oVQ7DVjkBfVni7Ra3nAsUTipUOZuS36pVGXfv
 Lx0fVnZyW2dxWrUM7oK5gfupctbnM/g=
X-Proofpoint-ORIG-GUID: _7ksqYIuqs8y-sziHsBYExGnIzGgbWN5
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a7f9f cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=NXT0im3LJDLon-yWyvUA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: _7ksqYIuqs8y-sziHsBYExGnIzGgbWN5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100041

On Thu, Dec 03, 2026 at 07:54:21PM +0000, Lee Jones wrote:
> When enabling the thermal zone, imx91_tmu_change_mode() calls
> asynchronous pm_runtime_get() and immediately writes TMU control
> registers before the device has resumed and enabled its clock.  On
> error, it also returns without dropping the incremented runtime PM
> usage count.
> 
> Use synchronous pm_runtime_resume_and_get() instead.
> 
> Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
> Closes: https://sashiko.dev/#/bug/linux-c0418783-a24c-4ee1-a794-72b47eb4dfce
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Applied, thanks
