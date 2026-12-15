Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343028;
	b=YObKtTZGNSpFY3epTf2ulAomQFgUyAMfdZm061c57rR+s7Qr537X96Aw5+6Tr6856EHW
	 SUnRFvVH0Wl0Nevzkv2yec0p96KBHqLqoC4uVrr/tcCAFtyL7kNAOL0oR074TS2ubYs4O
	 kdcMjYkrK2wloaoulXZJyybcu7dGIb7gYU/4jXXOUeVsxO+N+HDt8Kiiw0JfJsn9VZ7RV
	 O/6mm0C90YORKkfkPc4gmBfUuk/yblKt+r4PyDDgWC/HKmlo8wPswOcv1aSo+zzy8vl0G
	 M7VpCPDIMXdjPblgaLvtDiioYOXHSNJAX6l/ZKGu1jBX6UcsVn6RBIYwY7YzJyc9z/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343028;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kNEWbh+wRnu5ue0O1BrsN2jnxCW79FvJ3bItPhQE5kI=;
	b=bXHQZZEC5ahQ2ay7bIEIlmulQEcc/m6jNJnuEbqh3hjSAC9p5cZYuG7qeJWFCKMvSGc+
	 Th3w0XfjKw1EOQiMyq1GmlmSSghhOdUjZand2wOb2iu6jRAl5VqBawCP2oQduW8C8oebt
	 JC8HCkH+JT3+O4jCRzo3FDgTKV6ElN3EAaUz7dsT5Sxdkskm9hAqLtafww9K+VRzbprb9
	 8S4+AcHM5L+HdQweO4mWXIXMBloFinKipWJ3ct0o4Oan6o8TjdfA1ligsMRas2fB5YNIy
	 VBosrFJjbGlQgj2da8gWJ5jpcSlk+uwO/QWv9nmctLsUdzdnu+/USz2VshlOKX6umAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SWouihHI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPyN+yFt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F5F606A338
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F5F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SWouihHI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPyN+yFt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Xt8866899
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:57:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kNEWbh+wRnu5ue0O1BrsN2jnxCW79FvJ3bItPhQE5kI=; b=SWouihHIyC0uH/mB
	+OFc5b5m7J7Cmrv8rYGqtUNFnWos/4SL/k/W6OS0sRiqOZBwdbM/FkwNOgDhEH2E
	sGFSN5XOz+UBRCJcQ7zgE8JMT97J3j3s8SGcmsK58pdHwjZkXc/5xYHOVTvZP6kN
	E0abG51hrh+LI+zeAiXuHGatE6cnFrF2Pr/KCTtQG+GjLRGEcVNOcIvNsPV1ZDaA
	8DotVxGZpJcLWHUZIlzyIGwn1xfCxduhp98EcdoKXoWzmrCE7NJduzItPZiO+rFs
	PEQFkUxkNXNplK33uoP4uTGDsE5XSfGws3AKnZZQRRBopBAtv/MJOThIyKdJTdit
	cmku4Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a5qb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:57:06 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495c71055bso192084585a.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:57:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343026; cv=none;
        d=google.com; s=arc-20260327;
        b=nBi+N54pP/0bpSTAKLyOsVvRxnANLoysmKQGqy5+qcsr1OoByabAiYkY8NouezfYF2
         6pBHplavoXagZJ1eoW43tel89nXVtpT7ODxV1X0pxfwkjBSs0FKbXYIFRiEbxrRAfst1
         Ooz8jzusrpErCa109P16/YvMRTyVqkQ3twIkYqnqLFjdQGRoFlHvl3auLB7BXuifMhz1
         +EqUXgku7uKqxZH4iaKsnxRKCgRU2ya/h3mRoh4BySUlP5//5Velna8QdFMGSGGtPXTk
         469Se3tpNNYf4sak2W50LkUn0WKGT6iAgv6T1cCLADosRvpy80TCxb+Z3HTzt1uej5UB
         X9CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kNEWbh+wRnu5ue0O1BrsN2jnxCW79FvJ3bItPhQE5kI=;
        fh=+XK9zCFCQYt/muY7lmHddhZ4pRKqGrqbTH1Oxuneilo=;
        b=Lwn9YmHsvPUhLNJLeqTtNQ4H1XiBrgFu9pTtksp1eSWUtPY/M945R49mMGqDwSy9uy
         jzi7Atb+FoUH9Gf0dpxRCzSPztp1S2yNQmFTTsjjlNK2zasrhKRn/CvPq2wXMhGXDcLf
         L/4xRXe2GzAeXD63LLuoMpLwx6d8cYUW7RTz3wzEomZ0T07cyH2CCs6iyG65x8zBhgTb
         eyJEdgoWtYu2MYEDH8Ie5nVGFeTG55ge6uS+cYuG43kjaJYHPUQ+krPqtI5V4ljgWpL2
         dI5w+QyX/2q2H3QGzY/jbBistEUNRDGuErVmlUUj/0G89psOlRxut5USt5kq+PDH2TfX
         ywFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343026; x=1797947826; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kNEWbh+wRnu5ue0O1BrsN2jnxCW79FvJ3bItPhQE5kI=;
        b=YPyN+yFt4eey6eSTdD5BdHCrDcoEISe2no+CRnEFmbasSZDF7D+xdOBQo8PCFRAb+8
         jkWW3H10xlmrLm9KVyGTkTtgz2TWRIRiUEuDI/Qe5MOZPkM5jCii16ClN6QT16sjAMSZ
         AVq7ntZgcfhHWOLYG7ImWUGpWsRH1uUFQPzYVVw+3u3SR50dFi1BeDHjmgz/WYpj1x1z
         vZIuvWUaN29EhNusiNoDv1aAhWfkO/KIIIjzbhUkSy+Mx74OyFwdlpwWvtAHufEge6zQ
         eY6bVDTUvunbi1z8mi6ybJYMNidI52ckBmXjJorO1IKpczpCxyVEaSWV5Maj4BqUbzSs
         1svw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343026; x=1797947826;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNEWbh+wRnu5ue0O1BrsN2jnxCW79FvJ3bItPhQE5kI=;
        b=Sl6tpivXyOgRo356YuC1Xi+RmSXaYbYYxvKABjNbdeKTsli+AVoE7Fb5cmL66Jp9KU
         H3lDz46W3EzWnQJMOW2JGdO6mng/cNW73Rv/Tj7Fc9xTAUXHfaTF1uAsft2Bl+GEXJro
         hPeNhj5RH07V5csvsINZWECijD5bD+Nh4zej9nNb3lJGItqcHtLMtBAiBFrmTzV7+KmS
         4ckjp4i/1O1avGHlLf0thXplqqdWETCYBTxKTX9XSLHex1U7y2yx6B+wOPHFh89i8d7F
         QcOnWbJRaPWrllVHVNqbrcmcHBmZNz/6PT0WQMFsk0Q3d4/ScEUUPLN2l40VL4yQzj8i
         av4A==
X-Forwarded-Encrypted: i=1; AL+hErHSeHGEIYaEPYtcJwrqBYx3/GajSJRz2E2ZBbMsBkBdJuDHtvOYubtpjMQgBhxdXpgu6j+lpBC14FqQe/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUHx4YTUNT2DeETlAdm6DcMhb6PHbAsfYhkZ7d9mIEEvtu30vQ
	rZ9GaSl+nWWIbx+vu3vYDtf9brgUgsUZFh6z+aOceUUiTbhQKI2Ku0ztF4oc/tqafZjDWUFVXhA
	vP65VK3TcC3UQYRYY5P4YNp/c3bYkFFh9rHcwXXKSepS9MZg+r+NGMUWJ18/FoLObrZTRE8iQGW
	R4TsReXMk0OlKlvkDjEyf+aAfXGS2WUvVaOnGWL9vd3Q==
X-Gm-Gg: AZFdTZer806HlEOppnYqlYxx8JD4oTWauV+DYRKxhgtjtX3Taeb747zqfiyX1f9VKN2
	mMKBS9lIuYVd86nqLssZb54ngtYPbuPE20LQDBeg4KGyF3FTV0luqrc4XtQnjFgWQPphCNIVb/e
	7DMzcGNSAidjjKEggNM0XHQRCVt0eXYQwO+/vY6xer8atjo05zbmNLBS/S88+9I8f8SDKFZjs5q
	PmJ42FURE7+sCdMR0es8RNC3kxMqj55Zzf3dvNJFucNAKVLh2U6Zb7GkDz9otjk+q52nnTX4vQY
	Ko2CMJy8RR9WEJ//O3gnmZH8C0+6B/RQJFpe6oc=
X-Received: by 2002:a05:620a:459e:b0:93e:c12c:f148 with SMTP id af79cd13be357-94caea9090fmr414649085a.82.1797343025813;
        Tue, 15 Dec 2026 05:57:05 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:93e:c12c:f148 with SMTP id
 af79cd13be357-94caea9090fmr414643385a.82.1797343025252; Tue, 15 Dec 2026
 05:57:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com>
In-Reply-To: <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:56:54 +0100
X-Gm-Features: Aa3M54ri3mwGYk4tynS6t--ljqoqhbu3VBLJpOAMvbZry6_UpAYQ1pk0803QLGk
Message-ID: <CAFEp6-2aYfLewS2YrCz9YKhf_4mZUedpVRoMhaexBd5RoY1R6g@mail.gmail.com>
Subject: Re: [PATCH 2/2] media: qcom: camss: Suspend PM clocks on runtime
 resume failure
To: gollusciolorenzo@gmail.com
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX4Su8zLxgl7lG
 pwZ8P74wIKvDrBGnnJAU8uStK+vOZxmC7syjcswNJt7n99jlIRaLnlAu/tnN64xXrGG1HfXJSV4
 vd+RDEQtynusEDaTlY5T7eEZXXvaCrnUfywP+3vAaubCdXA2mGDHcv4ZOLf8D9VRolxAAlYUSLn
 KBP8+RVBcJQX2PiV8Q2SdhWP7HVp8KujMeUEIFcUlfaVecpP6274y1WwLXmtxgSZFzPs+iGBh8Y
 KAQcLmVd29xlOclBh3ODFUjK5EvJJn+CiUBEpOzl5L/F6/84xDYzEGn8ZSZvxiokwgAgr8VKTpz
 e3tXVzVD7zJ3sQ1qSwP26gSAaaxGxFhIOxn4Q1592CpAj7RuF+efUzjRAM6dcdl86luPKu99lN6
 Xv+kpSBfae+Z97avHmpiWe+ie/k4mlU6NEfPxwJJDae6PkMVtyiOSofQqVnJ5zxN90hHrAhSUGL
 Y8sK5hiXfvv7URJ164Q==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b214732 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=ECIv0Nutbf0X9qXfpXwA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX+iNTXEp3j0b+
 1N1XLdU1YChufHrpnamzxjtcgk4LQQNDzeJgFLFlcFqfZ40GgG0fzVMz4geaVF7DP/OTdT4tcm5
 akU0n6HpVKH3VBlUo6S6V6CMzrXPTWA=
X-Proofpoint-ORIG-GUID: CwIZqItawW0kB2uw1zFIG1XuXByQuKzp
X-Proofpoint-GUID: CwIZqItawW0kB2uw1zFIG1XuXByQuKzp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

On Tue, Dec 15, 2026 at 2:12=E2=80=AFPM Lorenzo Golluscio via B4 Relay
<devnull+gollusciolorenzo.gmail.com@kernel.org> wrote:
>
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
> camss_runtime_resume() enables the shared PM clocks with pm_clk_resume()
> before voting on interconnect bandwidth. When icc_set_bw() fails, it
> returns without calling pm_clk_suspend(), leaving those clocks enabled
> on a runtime-suspended device.
>
> Call pm_clk_suspend() on the error path under CONFIG_PM_CLK.
>
> Fixes: e4a73365ec8c ("media: qcom: camss: Add PM clock support and integr=
ate with runtime PM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/media/platform/qcom/camss/camss.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index f0125792e..09949434a 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -6540,6 +6540,10 @@ static int __maybe_unused camss_runtime_resume(str=
uct device *dev)
>
>         cpu_latency_qos_remove_request(&camss->cpu_latency);
>
> +#if IS_ENABLED(CONFIG_PM_CLK)
> +       pm_clk_suspend(dev);
> +#endif
> +
>         return ret;
>  }
>
>
> --
> 2.56.1
>
>
