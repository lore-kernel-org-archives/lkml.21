Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584115;
	b=b56lSt8RVDFQ4o48PrF1LxUCpv7AV38XNOkOAFauQlpv+hB15wJBSWZcuDagcWJSxGTv
	 QyUFV/i2RlHpEKOUAKy5bSlWuPdQrUDLC1Fin91rZyLsvmKADTT5n0N/eX5YWTQDnypug
	 z7g9CD6lcpXYUS5Ys016ylOCT9/GTiYlmpe8eAZzgr9/BlVBYDdPrIl9z++YqHfIsOxBw
	 6y0eRH+HbcoqILohMwEwTeHw6SyYieBCM9ql5FeMQqegjGcb0pY1Ba6znNiOzmGWVr79i
	 kls5xLT5dfspTQmbc5LdpGe9XrK2weQ2ev5+ORwD2M8edbr6wC4edmlefrBs88IZCRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pfYcOYKFujorTta5nPfB6IYnN2RkJVtswKGrnzBni2o=;
	b=Zf6YltuybMkWf91NVxjfGpiEhiSnrmPsQJ6+D5PsRG2Fe0VpfEFHMmmBZALPKRLmToq0
	 LNo9O9E3zMz0RsIN6AVEsFSrZnUIm9HBb4e9Vt19DUOEP3GWt+a6AC7pMtUlc+s5XpfW7
	 TSQZgrlXG0WK5g11miMAkSthgg5lK5aW6/G9ZcXPiAhm2xCoVU06Wb7ZFl+CUxasOs+WX
	 X96NMKzzNUyno0x1J4XjC6yNtWwyKmMOr/jlmgvRocwdL+4JrnMryLoxFM7LOUFADDSrZ
	 Rz9gQCCkDLYFkLebvgNFG/G4nz1/ntWtUhhi2bIMzicYqAyHAC1nyyLJXb2qZwspWBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZEWf34xy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BrwvZbQa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32777606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32777606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZEWf34xy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BrwvZbQa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8KA1844802
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:55:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pfYcOYKFujorTta5nPfB6IYnN2RkJVtswKGrnzBni2o=; b=ZEWf34xy3YyVJbMZ
	5600mAzBz67uJWpi9LfKbgpgOhVbJkEO82gXqSOMRXkzBblvOAiWWJRZ1OsBCjsh
	hxUvhBFyfE92a8iC0sbyDso5ujJ9mYf3aRI20gU71FDTdKN7WlSnAmdkzZu97CJ4
	9RoFTT5pqgq1DEOOZnVzS8fRJBBTRiZuXfCdhgCC4RfiG8yeADy64cpg8XZajrjk
	FSg9VLzOA1PeljnSa+s9vNaIYqmNyYxoT5Biw48JL6n0HMYAVuj9YtzVigSQbbsr
	6vX0mIz+Z4cp2zli6GEFbLtjliJZtj46yOklBEQBL4Yc0+b/SuOH5vRm4nrn692u
	U9A5KA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0mfc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:55:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9308eafb465so469081685a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:55:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797584111; cv=none;
        d=google.com; s=arc-20260327;
        b=MSrDEhywdE/Jh39/v8jxcoql3hrAXSdzgrmuNUPbQeDL7XYPs/CzMYoYktj4WPYutt
         SElhXgS9e9CcrZpLJcjSMhQeLuTNqCLx6sQ9gXM42nHdchr2kI9fbNuQyLUU3b9iBHQx
         oUmNpYN5jaD2VXEZ0QV8kBrihYgb4401SMMfYXkVygB5BakQ+3BzO+dT6SKNPhdtNeMC
         XC2IoHXCEm1LyGp2HrO49ZLOZBTsSY9UziF+4BRYuA3dLZBqkh4izTW5eew6ALe1XFwJ
         U2UWq2hGaf88PPxtiehjrfPkBCge6m6pyljmTohezLxOBKyB3YLCedjX5vFdkrcyfjod
         jxUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pfYcOYKFujorTta5nPfB6IYnN2RkJVtswKGrnzBni2o=;
        fh=9eiPbbCSCMw6GsF+fGAKcwJR20N5qdpmBU8MVyd07WI=;
        b=L+2T+xg9fDGu5/pMoBb6RjZG7kZExZXX5x84GQHf5qs4SkhKjpqcGWL+q4SSFKMTvj
         w9bUz/AsRx4U2Nfrf3nStdlOSn+8jzp+O99VcS2RGxgDXGikczSIlOXRsY5SfJYru2EN
         Hmqkb3TQQSLY4/+HghHdm9Wj2401bsCmRSR0CsgUNl8qlsOrnhF1wA+37TnBH9q7Ja11
         Md1Ep7G8qPQ4kRwj6q5WxBD5BvJ9eOohqDSM5OadU65F3PKQrySTQoTaVJt7T+iR4SBH
         D0yEsRs31FLgftCJuTH9uKYCqh6YAzFz5A8TRfNk4IJyp21X3ZaoV8N4UMLnWAzj4Hci
         MGcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797584111; x=1798188911; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pfYcOYKFujorTta5nPfB6IYnN2RkJVtswKGrnzBni2o=;
        b=BrwvZbQaeBMtX49sxRegMWM8tKepcc74eaIU+25gc1WAlpAxrtilJln53cj5qD6cdI
         Pd5pI41dBVWvAtlUj1i2dPlTdk1zSUE2F+do9VYp6CDImV5SARDFZz/9JkDMOdNLk+05
         TXJhBxZSX1i/TLZbAE21WntopOI7N9X+kyPJNelieWmjHKK0KKpLvD5yw9J9IMmRkA8N
         kvunItqxgjqWebLzhxZgjUx2B3zzrFKeU+N1PZly8Z/QR0GHZVkVCiYUMcc/WxzVvope
         E5fST2lOomwG93Ey48q0uJJIpQEeIQuuCJWg97QFr1TNt3qi1SMBMuJwHiuS8LWHkPHx
         YfHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584111; x=1798188911;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pfYcOYKFujorTta5nPfB6IYnN2RkJVtswKGrnzBni2o=;
        b=aIcUmm7GMGTQRAw9quI/YASrzcF2IuqPjv+4mpkA4AOxek58UBo0RTHiwD67v8SHcN
         Bk7GmJSqmA67+ydzPeCRBweF1vJJPXmJsGuWHhKVZ90GicdCnPtUkEOFd1mp8OPvfdJG
         OXyUtFXVxOFYxHdmyh9fER6V6ovmFkinl9Y2BIOgflCAZd4hHAaHZ3lGymoj3m+03IR5
         RplV56HbHrVsAQE8XKuj1nzvJj5F67vL9Y0C1JOVxcjN+tpd0oVWBLnG3GJN/1zw+BR6
         UrbfEaxudwWL+id47gsw+5OVH9sjBnxOF1fNN2g1D6cTZ/chV9fVlYU/hBn22glA5dS9
         UYPw==
X-Forwarded-Encrypted: i=1; AL+hErE+FxJ6iaQzoMVTf2/a1aNHuiQWvWuSGy+n7k4zGA4d6Qc/WT3lWXGDnMRywUmOO+VU6QuEBY9nQyVLQA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBJvr/z/gt5+ATUuYYsdLTjWIA2/+WIUD7dkIC/+q9UgGbyeMN
	bmiBlIYO9iGQuTT48R9/UJip9QqYrBtVHbhvNC49pBC28T9r2OB63bKBzK1sARDh4bXpFu7iGyw
	EFeusdohgb8azOAs2nx2CNkOSp4Ty9SxnkrK9jgMxp9z4ny9MB8R42FhWqf2rShBU9errD2riXM
	z2/D2aSvgzZCKyHPSobK9QT+rVqJpRguGUSQQLMyH4ng==
X-Gm-Gg: AZFdTZfJpnppdDZ6/5GYVi+4Hhf553PoQWyyRQzR4mxiwy3oeQ4TNh7Sh2HaEE3TU5e
	BoXPV7dLc/LOUkEjb1HPhvWr2/HAP1g7IgY1iVQOnDg+i9cr7jBsOgDGY3cijrxiJSnJHVnehBU
	53P6SCG2+6/iVn2FMpPGnceHPU02mw2CxGWYuT7DvcRA/sTWWt5MBC71FM3kKPq80pyabqQHgq8
	4RBPr7jYHNBb+R7oyCSCpokQ0+hBT+OjXakPqx+NDU5oPfeiz+yF4/u02nM3ZMVkmr+zxFUKUFD
	venbKgYCDDaI//cDu7czgoRCsSu5e87gCF9CMqk=
X-Received: by 2002:a05:620a:288d:b0:94a:d25c:ac3b with SMTP id af79cd13be357-94f142062c8mr869653185a.81.1797584111500;
        Fri, 18 Dec 2026 00:55:11 -0800 (PST)
X-Received: by 2002:a05:620a:288d:b0:94a:d25c:ac3b with SMTP id
 af79cd13be357-94f142062c8mr869648785a.81.1797584110995; Fri, 18 Dec 2026
 00:55:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218013857.65431-1-guomin16600@163.com>
In-Reply-To: <20261218013857.65431-1-guomin16600@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:54:59 +0100
X-Gm-Features: Aa3M54qIvTgldOSFrg0WNBBth56jEE4FKFVvs8hSR1BfpG_Gm7Ax1Gkflx4qkIg
Message-ID: <CAFEp6-3cdWg_YK2bYYW_o6RXHqYwUWwms_h+LHEpo8KwJq6wJw@mail.gmail.com>
Subject: Re: [PATCH] net: wwan: t7xx: Serialize FSM notifier callbacks with unregistration
To: XinCheng Wang <guomin16600@163.com>
Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Liu Haijun <haijun.liu@mediatek.com>,
        Ricardo Martinez <ricardo.martinez@linux.intel.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        stable@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bin Yu <byu@xidian.edu.cn>, Shuo Qin <23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: w46l64uNNEGLxmTEcVKl_xCa1PpBrg6I
X-Proofpoint-ORIG-GUID: w46l64uNNEGLxmTEcVKl_xCa1PpBrg6I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX9PnHzFZroIC8
 ZFJNUv11dURnEwD2hKYXQUj/qwaFR66ZEJ8grnrLHoDte7lKGTAIOApVakiIq+q7esvBZVvyI5+
 iD7RQGHFlG31x8T6GuLpCFoyaE9J372uqDFCU/WLCleo9EbPJP8LUgOiSG96wZ4M5kYLXEI4z0V
 cfGg1NNYk1CD/On9hQxUti4QSSO958w7Wx+56RZBFd7+1WdDTc8/1Hf94F2ljSjZ2n1A7lVmdK6
 W+/woePMTvfnxFKspHdZ5uwu0aD/Z3VptUgGt+rOW0aDE/ZipfbzBaD9yrQqGuI3AHP2r27SjrK
 H3xdqpD8hE18ivnUFtUq3/EFROyUhoKAlNwkm/g+IX6G5lSeYn4zGg+SHv4pmUPyil+Cb/jbWQI
 ls0Q6xtMnFXMLtLSfY+Fjj277OFUg00Uxigw6BNaNEHUCB5kKSDhANrVEArVB3kPam0Dmzpbj2e
 zxcjUjR6o//0emvxySQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX8uSNnL/6+ABk
 QaOEZEXyzyrP8XiSxOCBep8TmvUkJggK8pn5KjPS5y9WFzIWk8/eQv6KSMWVCM/xF4hu1UNcnWm
 Tz/VR8AW5XB/BoLF8g9KAHXECu0+Z/U=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24f4f1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=Byx-y9mGAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=bnkzCV7JIXeX833MFYYA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180035

On Fri, Dec 18, 2026 at 2:40=E2=80=AFAM XinCheng Wang <guomin16600@163.com>=
 wrote:
>
> QEMU Q35 fuzzing triggered a fault in fsm_state_notify() during modem
> shutdown. If the PRE_STOP wait times out, t7xx_md_exit() can unregister
> the CCMNI notifier while the FSM thread drops notifier_lock to run its
> callback. The next iteration then follows the poisoned next pointer.
>
> Hold a mutex across the list walk and callbacks so unregister waits
> for both to finish. All callers run in task context and the CCMNI
> callback can sleep without modifying the notifier list. Codex helped
> analyze the logs and draft the fix. Testing was limited to x86-64
> driver builds with W=3D1.
>
> Fixes: 13e920d93e37 ("net: wwan: t7xx: Add core components")
> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: XinCheng Wang <guomin16600@163.com>

I think the commit message buries the actual issue. I'd suggest
stating the problem upfront: The FSM notifier callback is invoked
outside the notifier lock, allowing concurrent unregistration,
possibly leading to a UAF. You can then mention the issue has been
reproduced with QEMU Q35 fuzzing, etc...

That being said, the content looks good to me:
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wwan/t7xx/t7xx_state_monitor.c | 20 +++++++-------------
>  drivers/net/wwan/t7xx/t7xx_state_monitor.h |  3 ++-
>  2 files changed, 9 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/net/wwan/t7xx/t7xx_state_monitor.c b/drivers/net/wwa=
n/t7xx/t7xx_state_monitor.c
> index 091d7cabd630f2b4607ceefb8fb43a2b0e29bd78..7c1dbd0db136f29ae120f4509=
e8d69eb7f0316c4 100644
> --- a/drivers/net/wwan/t7xx/t7xx_state_monitor.c
> +++ b/drivers/net/wwan/t7xx/t7xx_state_monitor.c
> @@ -57,42 +57,36 @@
>  void t7xx_fsm_notifier_register(struct t7xx_modem *md, struct t7xx_fsm_n=
otifier *notifier)
>  {
>         struct t7xx_fsm_ctl *ctl =3D md->fsm_ctl;
> -       unsigned long flags;
>
> -       spin_lock_irqsave(&ctl->notifier_lock, flags);
> +       mutex_lock(&ctl->notifier_lock);
>         list_add_tail(&notifier->entry, &ctl->notifier_list);
> -       spin_unlock_irqrestore(&ctl->notifier_lock, flags);
> +       mutex_unlock(&ctl->notifier_lock);
>  }
>
>  void t7xx_fsm_notifier_unregister(struct t7xx_modem *md, struct t7xx_fsm=
_notifier *notifier)
>  {
>         struct t7xx_fsm_notifier *notifier_cur, *notifier_next;
>         struct t7xx_fsm_ctl *ctl =3D md->fsm_ctl;
> -       unsigned long flags;
>
> -       spin_lock_irqsave(&ctl->notifier_lock, flags);
> +       mutex_lock(&ctl->notifier_lock);
>         list_for_each_entry_safe(notifier_cur, notifier_next, &ctl->notif=
ier_list, entry) {
>                 if (notifier_cur =3D=3D notifier)
>                         list_del(&notifier->entry);
>         }
> -       spin_unlock_irqrestore(&ctl->notifier_lock, flags);
> +       mutex_unlock(&ctl->notifier_lock);
>  }
>
>  static void fsm_state_notify(struct t7xx_modem *md, enum md_state state)
>  {
>         struct t7xx_fsm_ctl *ctl =3D md->fsm_ctl;
>         struct t7xx_fsm_notifier *notifier;
> -       unsigned long flags;
>
> -       spin_lock_irqsave(&ctl->notifier_lock, flags);
> +       mutex_lock(&ctl->notifier_lock);
>         list_for_each_entry(notifier, &ctl->notifier_list, entry) {
> -               spin_unlock_irqrestore(&ctl->notifier_lock, flags);
>                 if (notifier->notifier_fn)
>                         notifier->notifier_fn(state, notifier->data);
> -
> -               spin_lock_irqsave(&ctl->notifier_lock, flags);
>         }
> -       spin_unlock_irqrestore(&ctl->notifier_lock, flags);
> +       mutex_unlock(&ctl->notifier_lock);
>  }
>
>  void t7xx_fsm_broadcast_state(struct t7xx_fsm_ctl *ctl, enum md_state st=
ate)
> @@ -629,7 +623,7 @@ int t7xx_fsm_init(struct t7xx_modem *md)
>         spin_lock_init(&ctl->event_lock);
>         spin_lock_init(&ctl->command_lock);
>         ctl->exp_flg =3D false;
> -       spin_lock_init(&ctl->notifier_lock);
> +       mutex_init(&ctl->notifier_lock);
>
>         ctl->fsm_thread =3D kthread_run(fsm_main_thread, ctl, "t7xx_fsm")=
;
>         return PTR_ERR_OR_ZERO(ctl->fsm_thread);
> diff --git a/drivers/net/wwan/t7xx/t7xx_state_monitor.h b/drivers/net/wwa=
n/t7xx/t7xx_state_monitor.h
> index 6e0601bb752e51cdfc348e443a91c338964ccb0b..60480e168f5d7d30d4ffd83b4=
8f283b91f7446ea 100644
> --- a/drivers/net/wwan/t7xx/t7xx_state_monitor.h
> +++ b/drivers/net/wwan/t7xx/t7xx_state_monitor.h
> @@ -18,6 +18,7 @@
>  #define __T7XX_MONITOR_H__
>
>  #include <linux/bits.h>
> +#include <linux/mutex.h>
>  #include <linux/sched.h>
>  #include <linux/spinlock.h>
>  #include <linux/types.h>
> @@ -94,7 +95,7 @@ struct t7xx_fsm_ctl {
>         spinlock_t              command_lock;           /* Protects comma=
nd queue */
>         struct task_struct      *fsm_thread;
>         bool                    exp_flg;
> -       spinlock_t              notifier_lock;          /* Protects notif=
ier list */
> +       struct mutex            notifier_lock;          /* Protects list =
and callbacks */
>         struct list_head        notifier_list;
>         u32                     status;                 /* Device boot st=
age */
>  };
> --
> 2.34.1
>
