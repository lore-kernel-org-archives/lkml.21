Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796269;
	b=C/U9iJUEYEYXUTStHFW2VqgtvcpB/e7cN/UTASRRzCg4KhXgB+xojOkwNb/NQK7d8IaY
	 l8+9OoEwuFhUJiKrOWetgKtGl0BgKJEsB1afK+eGXm+FnkteWHOCDTj4kc+LEYXa4gB0L
	 mRD1wWQWCRPzDj8Br+s0GOBFaoCHfnyaktIrFPVZSWRIvPLO40Do6W3s+GDcstNDCiXck
	 +kycCo1SVloW1kFCJ2TIQYgYjFHbHC/7grRwXx4uy/ouLcI6rsYHwBW7lHuS64TfffK2I
	 N5RbocvY4htvkqpcjVOwznHa2stZARUYUUXmFYfIqPqme2RDvyIqrIdKIUq3OW/vahQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796269;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/P5DBQK5gHWdKCuK2ROEOAj5EAMBCHpWw7rmkqRkfI4=;
	b=v9E1SBPcy1m+vBHKqFawSQKwiDNPpKBaYW52ezxt4MjlPYzo6Uj++oqPdAMsvC2CuyIl
	 su6iA63Zed6XQdmkHXNOJ6ZaF0LTpn4HBCdY87T2JLix6RV5JdEK4QxqmKEnoCOLKjfIg
	 d1SkYsnXRcC6I52fxZMiGZZE6XL1tsTj7Tufvkie4mFpcQYE6GBl4kJnNvgSSbqRVm02B
	 76jwlWkZ15iTkur49psrGN2PaRuV46hGy3Sk2Pa1Soxnzp8nEX3IzpJwgqsRqHmuFH1QH
	 1/xiJ5PX7DP/G3ppGaalMMiyL+DBqxzTLVcV4odkgVtpNLwA/UJkYA3mho3Iz3ku+BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pxXQNFDF;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25CCD606A680;
	Wed,  9 Dec 2026 06:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CCD606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pxXQNFDF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=/P5DBQK5gHWdKCuK2ROEO
	Aj5EAMBCHpWw7rmkqRkfI4=; b=pxXQNFDFeE9A/K5hH7crdWTGaTFEp0pnt7b5c
	83iNb9UCKPe71FTMQQf1JZvqXd8swscLtEzUQzLBDDfNqbeNpLxrVSL05M4Mk3MP
	rrdrpvo/dP3sHdK8pIkYmndl3PJQAq5836FrSj3mDps51M1QlWS60t23Rlx0d9ct
	Rfwphc=
Received: from [127.0.1.1] (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAXfiJi7xhrslBCAQ--.307S2;
	Wed, 09 Dec 2026 14:04:18 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: andersson@kernel.org, konradybcio@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 abelvesa@kernel.org
Subject: Re: [PATCH 1/1] arm64: dts: qcom: sm8750-lenovo-elden: describe
 camera PMIC inputs
Date: Wed, 09 Dec 2026 14:04:18 +0800
Message-ID: <179679625835.4019180.14963105166187788552@mail.ustc.edu.cn>
In-Reply-To: <6da2fa7e-0952-4908-8445-33e0b6720417@oss.qualcomm.com>
References: <20261206140441.3420706-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261206140441.3420706-2-xiaqinghuan@mail.ustc.edu.cn>
 <6da2fa7e-0952-4908-8445-33e0b6720417@oss.qualcomm.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgAXfiJi7xhrslBCAQ--.307S2
X-Coremail-Antispam: 1UD129KBjvdXoWruF17Gr13tr13Kw1rKr4xCrg_yoW3GFb_GF
	92qrWUKa45Xr1xAanFyF45Wr9aq3y8C34rWFy8J347CryUA395JryFvw1Fvws7Kr1Fk3Wr
	ZwnYyw18tr1FkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbsxYjsxI4VWkCwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0x
	ZFpf9x07j0fOwUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREPB2sXQaNxMABAsH

Fair point. I tuned it on data: 10,000 recent LKML messages, 2026-12-04 04:55 to 2026-12-08 03:33 UTC
(cut from 21,208 pulled off lore), split into human / bot / ours.
Where we were off: cover letters sit at the 86th length percentile of human patches, replies at the 71st
(median human reply is 7 own lines / 277 characters), comment blocks run 3-6 lines where the median is 1.
Hard lines now: reply <= 12 own lines, no greeting opener, no "hope this helps" filler;
comment block <= 2 lines unless it carries register values; cover letter near the median.
Each rule cites its percentile and msg-style-check.py --reply enforces the mechanical ones (skill upstream-kernel-style, section 7).
Written by me, reviewed by my coding agent (pi).

