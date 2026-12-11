Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982860;
	b=a8H7zVuvidkWdlG4Ls/UaMSVfwVCBAbEW4RSRRtnNwOZxZUec84tHpuTUF0+h0Vwntam
	 OKjcxUoDUKQAd3QtEsOJn5ZJxd5E+Rs7ufSM7Hf8saOvMg3zSY3DLuBs57EciA9r6P84s
	 vZIltw/VJwlq2Uws/oTx2dbvTBVvlQPtxcWFyV/dWsW+LjSvwhK3C3kMEon16ieE5qQfp
	 ykm2CsQXIojslet1V0I/bm9oBvXxPGzakFnxXQihATGUCOTcp18PKhavVzCLyRojhC8+p
	 Q/fc/k9MciYIbnHzrBnY8n4b314mZUKQKTP9Gj+b5xCd81iujnNcAT//oz3e678S6Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2FSaMUYWN7eL5VilEsBqI4QHP60EXEGDUBrEvzmiuEc=;
	b=ZlQCumraWZ2VaIxeQK6iTq0SeFOuRDZFmYJ60XHXYLLMBRTFapxCwzW9Zf9SYJe9xAwq
	 r4fRIVfVUhp7Ifj0akf/cq8VYFRNjBodORguqMzx2dvhnjtXI/F9ciHneMpbey9V3gA79
	 WPoByRR771ctDh3Sx0hKQh2DFlpS8zA3GbMBGu/QujIoHmpcJ7mfUrLZYwBNOJ17lPXBM
	 3bsQ9nzBfw9qjXWph6FLfyj/bBWWFT1S404U6xZStP9qcsNMdn6Bue3CLHzoogj0ApesU
	 wyI7WOCwH4u690lj0hxEOAbM1ZKOflIN4uOZtd6Sb1TRgCCxxbVnWbMUWsFATFxSvgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m25F3sCT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gjSScJ5q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44E6606A687
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B44E6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m25F3sCT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gjSScJ5q
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p8Kc1473757
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:54:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2FSaMUYWN7eL5VilEsBqI4QHP60EXEGDUBrEvzmiuEc=; b=m25F3sCTkeYkdAMg
	TREpClQ3EjPCswwY0sr1K4/Rskc3h98iUf5jY7NYTOOjWsNolrefpEDLTsfGhpDg
	vVnQ8ViGQwnDKn6P9NCChG0svWXvL1TCfUoGXimRStwes1Chow6lr6ptJV5cjvAY
	0wOxOp4vvjENfxOvgPJNJ/fLcMw8hVaa/X5Kvh8bqzQBa4n5Yduh0HjkJXHIkgIE
	5aye46jgmolhtUD7tIF+fJ1rogNi8aW52i5a/0xVu6eiP6HZfmx1mCi+NvZwxrWR
	NWo4CS1l4T2ZjNJ0el3SlAEVYOxoiiCmBy35RLtf+bNZ6X+WI6jRQs1T/OauT/Ke
	fA9ZJA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf0rkt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:54:18 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f20addba1so131828185a.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:54:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796982858; cv=none;
        d=google.com; s=arc-20260327;
        b=eS+kQDGJEDaCYop028QurlUdZ5YIMRes3B3w2hgGZIEiGk4TJ0Vj+xYCnwouOaL27m
         m9FkiGp7+NXyjyy71BN1vzNSku4BKSctqZ7lkBrQvT7kPSANCa7p19HOz2h6ucKS1Uap
         lv9A1DS5Es7fWkjsYJy7TJiGTILm0gOvr7DZf3+Fe4HnPiSYQN77QJvbJ7CpKkX2z6ua
         jjmjTsLl5VO1QfZuzqAb5j1KigT6PAo2hxuJ4r1hM4iFDZ2tnV3sh2j/AJw906Yv4ea9
         +Vh5TcP4JHFIZF5y8bOA2gJmFzAVZCTR+Y/A91wyGtfHFq1mgGDGXeHSqtenVKVlJ+Ss
         +IAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2FSaMUYWN7eL5VilEsBqI4QHP60EXEGDUBrEvzmiuEc=;
        fh=Laaex7TiI30P9VIaSkRjamjzm+1NHpNMdJnDLkIWdO0=;
        b=aNlqPWEaQ+KamRUWKPmEO4bmmJjkkK1JbAO6+G6hCLfhtcSwVMmKSLJxhm5/3qFqSF
         7RWCeE7Aa7nyA7ngPIc+11dMOVz8C5VcQyt197RJxZukuXDMFNETRdvUpDXEcOTuwKOg
         QxW0ymshF7AjlTENAtLeWvp3LU5Wgj99C9yIcq+0BEiTJLjguQppAMV6dnTlWnKAuVWB
         2rAen0OXyzy4q99xynIu7YbslS6maRjHmg4o4mWO7q7OWaSkEU/bmDckm0Qgh3UH7+kq
         pw+mjK2zoaP0XVkBqWQ05OQaBnSScbCLL+G/8xyLswwivP7DmtRCwu3oke/qA01M4/Rz
         x+pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796982858; x=1797587658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2FSaMUYWN7eL5VilEsBqI4QHP60EXEGDUBrEvzmiuEc=;
        b=gjSScJ5qDkqrN+61PpssHmRIDgaHV79S+on9ofORTg+TcqYuDaIL1PHb54vv6AhDWv
         FjJMXaWB9u0wkhdTM056TrqkMoIQHFKnuPDl0iEQN0RfOsrimIbopzNfaq48lfNXO9Cg
         G4BzAtScLSsk8W+nxiybh40GAXRlMgPHwsyEVuSBRgpMAuCygqJBmfCgzonOW8ToNh6I
         8QSk8VOWMuseQLulb0STdYYELHrR1q/e+m//zDyTA6hDTB8BR8nqSc9LbnDXhgrup29G
         1BI9/32Ewux8J3xkek4f+ieWtI+SROE7taDPNSmI1xldwM6Rq6wLtlY84BuOR5osJAHi
         PpIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982858; x=1797587658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2FSaMUYWN7eL5VilEsBqI4QHP60EXEGDUBrEvzmiuEc=;
        b=2MMV6YGWAjq5x2MOlH4uvntUWqmSWbdD7YqrOLBQgsG/VgxmDql1xcBK1tNjyXcj7R
         jDpd1f6WOB1gnKrl6FjULW+kmSYPWIUd97OD+gy0MMqeQQBqpKetfA/rGZXhCoYZyAkR
         z6f37uddt83ZxjBymYhmbutih41iEwjwauJLKx3Rq9E1+4IU66CbomK3+kGTPHydVbWv
         rFcMkpBBA5MnNEbYU1yd1PRRZU1O3roUB7ktwKJdWqNx3JWxaNR8Qi2k+l0AcbOs64jS
         6IDkSks00iUlGRf+fAWsXDVUjiHzvqfyHP97cJQSZX6cTR512NX/CkoTjB/EPzOw3hWP
         plqg==
X-Forwarded-Encrypted: i=1; AL+hErHdPbqxq1XCGrk4Crhu0azJcmRGDhwLMdZxfrnxics8ok6xVI4WLADk5tmJuc4S0jwH/S7qi6Wmi44ZPZg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MrfFDJ86V2xvKGkghpTPdU/MVNNXOZDNI72S0G5tH/zS+/axs
	KKqZ8knVEL1KW1iNArnJ4A96xgKnSFpV02I++XktYsQdkG3g8k2wQ0sfVQP4ZU61LtBOdX3vIYI
	BtxElPxQs2oCG9tUwRuJLQxPX84xPE5Z28DX8VWhZtCRr7UGjhHcFg4XXGq0SFFga4Eckvoq3jh
	ZroQBuHlRGTjNdcH39zCD2eHuucC8ygh+Elln+K4Xg+gevr0iH1iKUYIo=
X-Gm-Gg: AZFdTZcdvZNO6FbPB9/ezezwo0H9BdonAvyL5uRSLzhTbpZy4uzCFpoYdKIvDzT/kuK
	83mVEnp1ln5BOthdxg7gxAwzCSLmy+Xp6kgHt9pcocS1GTlg2EhGEiWpr1OqKei5/UuXXZOlO5Y
	Za1SAmMkmITCF8JwywCBMTrK1uU0RPDz8l5lgq1iDvXEpR4QDD9FXozvNW9QMYSdiDL53elZWqa
	JDInl53wldpsQEz9Cc7NBeVsdrETsfyu9q3r2MGG2V2eYLPND8ZftAdr2J9EJKWJCkup62+w/vn
	4gR/Kvn26A==
X-Received: by 2002:a05:620a:44d4:b0:93f:2bca:2cd8 with SMTP id af79cd13be357-94ae6dc1ce6mr261813485a.57.1796982857783;
        Fri, 11 Dec 2026 01:54:17 -0800 (PST)
X-Received: by 2002:a05:620a:44d4:b0:93f:2bca:2cd8 with SMTP id
 af79cd13be357-94ae6dc1ce6mr261810285a.57.1796982857238; Fri, 11 Dec 2026
 01:54:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com> <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
In-Reply-To: <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:54:06 +0100
X-Gm-Features: Aa3M54qIQw_TNUGgBvxW0vdW0-PquazdhFx-LXmXPLRNWkBJWgr63dXMS79dyls
Message-ID: <CAFEp6-3=FSjHb8fVWC=d6_AuvMN=c65ov6dnP5AVrtX5TjXB9Q@mail.gmail.com>
Subject: Re: [PATCH RFC 2/7] bus: mhi: host: pci_generic: add a DT-selected
 flashless SDX55M profile
To: me@dawidwrobel.com, Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Abel Vesa <abelvesa@kernel.org>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Kishore Batta <kishore.batta@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Johan Hovold <johan@kernel.org>,
        Chris Lew <christopher.lew@oss.qualcomm.com>,
        Daniel J Blueman <daniel@quora.org>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfXw93WqzO7d5bA
 KpobhvYres90qw9fp6ut1G+khT7+gcpILI+GHQO/k9lY9Vnb3eUV9wdjGUZsXdo7FFwc6W/xm/C
 tqfmcdO2rqnTR0Rdeo5ONR5dbD6AMqo=
X-Proofpoint-ORIG-GUID: ihmBbLYuQazs_FvDNPTHXr-ahpxGfhNj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfX9Ss1wWs9Pg9j
 y1mePCV4vy+Ii7Kvebo+Fqmyy6IQtuO07vTrHWvcXrpXVafofz65R4PLQT6tjuPeKNbD1hzcsRd
 k5onf3XsMyG7nE05JxkVp2kK6V46kuniyZYEhCmwSuMRDnNdJh0wkRk6dj4zQA0gopd1COxviKA
 P4KKltrfGrJPwl2oCZ12LUWo5VKww9Uupk/Dh+ovI8zfaU0CndlpgKOZEMIwffbEcSHujS7u0wu
 yPFXNABIND/jXH3UI6kaYx+1FEhdMtWaSGdorHqcpHMcZm+/ok1RVT87HCvyxt5rO8msAScu2e5
 r3/9a82ninN2OaGkQPI7CBVtZDl/sRltrt6C/zFxdbhTkd52HAdce5gf8MFNe7TZWP8SszBC2vo
 6ovWjU/7QLUsl+F1081+1EeR3NoT5MD+imttgV9PGLE8cq2/yKtX3tuWOMG8kaKF0DrNJYWPDwN
 9x++s2+Th2J6hAQbB9g==
X-Proofpoint-GUID: ihmBbLYuQazs_FvDNPTHXr-ahpxGfhNj
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bc84a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=br21HGidAAAA:8
 a=bmK9QPJivaian7kMEF8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=rq5_1Q1BYlbxkLLkNd_B:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110039

On Fri, Dec 11, 2026 at 2:51=E2=80=AFAM Dawid Wr=C3=B3bel via B4 Relay
<devnull+me.dawidwrobel.com@kernel.org> wrote:
>
> From: Dawid Wr=C3=B3bel <me@dawidwrobel.com>
>
> Embedded SDX55M modems without flash of their own boot from the host:
> MHI pushes sbl1 over BHI, and SBL then requests the rest of the boot
> chain from the host over Sahara on channels 2/3. These modems report
> the same PCI IDs, including the subsystem pair 17cb:0306/17cb:010c, as
> the on-board SDX55 of the SC8280XP CRD, which boots from its own flash,
> so the PCI ID table alone cannot tell them apart.
>
> - Add a flashless SDX55M profile with the SAHARA channel pair and the
>   image table the downstream mdm_helper uses.
> - Route its channels to event rings as downstream does, because the
>   modem does not complete QMI control transfers on the shared control
>   ring 0.
> - Select the profile when the endpoint's DT node has "qcom,flashless",
>   while other devices keep their PCI ID match.
>
> Signed-off-by: Dawid Wr=C3=B3bel <me@dawidwrobel.com>
> ---
>  drivers/bus/mhi/host/pci_generic.c | 119 +++++++++++++++++++++++++++++++=
+++++-
>  1 file changed, 118 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pc=
i_generic.c
> index dcd49cd15074..55af4ea0a252 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -11,6 +11,7 @@
>  #include <linux/delay.h>
>  #include <linux/device.h>
>  #include <linux/mhi.h>
> +#include <linux/of.h>
>  #include <linux/module.h>
>  #include <linux/pci.h>
>  #include <linux/pm_runtime.h>
> @@ -340,6 +341,40 @@ static const struct mhi_pci_dev_info mhi_qcom_qdu100=
_info =3D {
>         .reset_on_remove =3D true,
>  };
>
> +/*
> + * Flashless SDX55M modems pull their whole boot chain from the host ove=
r
> + * Sahara after MHI has pushed sbl1 via BHI. The image IDs match those t=
he
> + * downstream mdm_helper passes to its Sahara server; images 16, 17, 20 =
and 34
> + * live in dedicated partitions on such devices (the modem EFS and the D=
DR
> + * training data), so userspace has to stage those as firmware files.
> + */
> +static const char * const sdx55m_image_table[] =3D {
> +       [6]  =3D "qcom/sdx55m/apps.mbn",
> +       [8]  =3D "qcom/sdx55m/qdsp6sw.mbn",
> +       [16] =3D "qcom/sdx55m/efs1.bin",
> +       [17] =3D "qcom/sdx55m/efs2.bin",
> +       [20] =3D "qcom/sdx55m/efs3.bin",
> +       [21] =3D "qcom/sdx55m/sbl1.mbn",
> +       [23] =3D "qcom/sdx55m/aop.mbn",
> +       [25] =3D "qcom/sdx55m/tz.mbn",
> +       [29] =3D "qcom/sdx55m/acdb.mbn",
> +       [33] =3D "qcom/sdx55m/hyp.mbn",
> +       [34] =3D "qcom/sdx55m/mdmddr.mbn",
> +       [36] =3D "qcom/sdx55m/multi_image_qti.mbn",
> +       [37] =3D "qcom/sdx55m/multi_image.mbn",
> +       [38] =3D "qcom/sdx55m/xbl_config.elf",
> +       [40] =3D "qcom/sdx55m/apdp.mbn",
> +       [41] =3D "qcom/sdx55m/devcfg.mbn",
> +       [42] =3D "qcom/sdx55m/sec.elf",
> +};
> +
> +static const struct mhi_sahara_fw_table sdx55m_sahara_fw =3D {
> +       .image_table =3D sdx55m_image_table,
> +       .table_size =3D ARRAY_SIZE(sdx55m_image_table),
> +       .fw_folder =3D "sdx55m",
> +       .non_streaming =3D false,
> +};
> +
>  static const struct mhi_channel_config mhi_qcom_sa8775p_channels[] =3D {
>         MHI_CHANNEL_CONFIG_UL(46, "IP_SW0", 2048, 1),
>         MHI_CHANNEL_CONFIG_DL(47, "IP_SW0", 2048, 2),
> @@ -413,6 +448,58 @@ static const struct mhi_controller_config modem_qcom=
_v1_mhiv_config =3D {
>         .event_cfg =3D modem_qcom_v1_mhi_events,
>  };
>
> +/*
> + * The channels of modem_qcom_v1 without DUN, plus the SBL-mode SAHARA
> + * channels a flashless SDX55M requests its firmware images on, with the
> + * ring sizes and event ring routing of the downstream SDX55M
> + * configuration.
> + */
> +static const struct mhi_channel_config mhi_qcom_sdx55m_channels[] =3D {
> +       MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 128, 1),
> +       MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 128, 1),
> +       MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 3),
> +       MHI_CHANNEL_CONFIG_UL(12, "MBIM", 4, 0),
> +       MHI_CHANNEL_CONFIG_DL(13, "MBIM", 4, 0),
> +       MHI_CHANNEL_CONFIG_UL(14, "QMI", 64, 1),
> +       MHI_CHANNEL_CONFIG_DL(15, "QMI", 64, 2),
> +       MHI_CHANNEL_CONFIG_UL(20, "IPCR", 64, 2),
> +       MHI_CHANNEL_CONFIG_DL(21, "IPCR", 64, 2),
> +       MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(46, "IP_SW0", 64, 2),
> +       MHI_CHANNEL_CONFIG_DL(47, "IP_SW0", 64, 3),
> +       MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 512, 4),
> +       MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 512, 5),
> +};
> +
> +static struct mhi_event_config mhi_qcom_sdx55m_events[] =3D {
> +       /* first ring is control+data ring */
> +       MHI_EVENT_CONFIG_CTRL(0, 64),
> +       /*
> +        * As downstream routes them: SAHARA and the DIAG and QMI UL chan=
nels
> +        * use ring 1, QMI DL and IPCR ring 2, and DIAG DL ring 3. The mo=
dem
> +        * does not complete QMI control transfers on the shared control
> +        * ring 0, and ring 1 must hold the Sahara driver's 64K firmware
> +        * buffers.
> +        */
> +       MHI_EVENT_CONFIG_SW_DATA(1, 256),
> +       MHI_EVENT_CONFIG_SW_DATA(2, 256),
> +       MHI_EVENT_CONFIG_SW_DATA(3, 256),
> +       /* Hardware channels request dedicated hardware event rings */
> +       MHI_EVENT_CONFIG_HW_DATA(4, 1024, 100),
> +       MHI_EVENT_CONFIG_HW_DATA(5, 2048, 101),
> +};
> +
> +static const struct mhi_controller_config mhi_qcom_sdx55m_config =3D {
> +       .max_channels =3D 128,
> +       .timeout_ms =3D 120000,
> +       .num_channels =3D ARRAY_SIZE(mhi_qcom_sdx55m_channels),
> +       .ch_cfg =3D mhi_qcom_sdx55m_channels,
> +       .num_events =3D ARRAY_SIZE(mhi_qcom_sdx55m_events),
> +       .event_cfg =3D mhi_qcom_sdx55m_events,
> +};
> +
>  static const struct mhi_pci_dev_info mhi_qcom_sa8775p_info =3D {
>         .name =3D "qcom-sa8775p",
>         .edl_trigger =3D false,
> @@ -457,6 +544,20 @@ static const struct mhi_pci_dev_info mhi_qcom_sdx55_=
info =3D {
>         .sideband_wake =3D false,
>  };
>
> +/* Flashless SDX55M, selected from DT by mhi_pci_get_dev_info() */
> +static const struct mhi_pci_dev_info mhi_qcom_sdx55m_info =3D {
> +       .name =3D "qcom-sdx55m",
> +       .fw =3D "qcom/sdx55m/sbl1.mbn",
> +       .edl =3D "qcom/sdx55m/edl.mbn",
> +       .edl_trigger =3D true,
> +       .config =3D &mhi_qcom_sdx55m_config,
> +       .sahara_fw =3D &sdx55m_sahara_fw,
> +       .bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +       .dma_data_width =3D 32,
> +       .mru_default =3D 32768,
> +       .sideband_wake =3D false,
> +};
> +
>  static const struct mhi_pci_dev_info mhi_qcom_sdx35_info =3D {
>         .name =3D "qcom-sdx35m",
>         .config =3D &modem_qcom_v2_mhiv_config,
> @@ -1420,9 +1521,25 @@ static int mhi_pci_generic_edl_trigger(struct mhi_=
controller *mhi_cntrl)
>         return ret;
>  }
>
> +/*
> + * Modules and embedded modems built around the same Qualcomm chip can
> + * share the exact same PCI IDs (including the subsystem IDs) while

I'm surprised by this. Mani, do you know if there's any way to
distinguish between them, perhaps through the PCI configuration space?

> + * needing different firmware. On DT platforms the endpoint node tells
> + * whether an SDX55M has no flash of its own.
> + */
> +static const struct mhi_pci_dev_info *mhi_pci_get_dev_info(struct pci_de=
v *pdev,
> +                                       const struct pci_device_id *id)
> +{
> +       if (pdev->vendor =3D=3D PCI_VENDOR_ID_QCOM && pdev->device =3D=3D=
 0x0306 &&
> +           of_property_read_bool(pdev->dev.of_node, "qcom,flashless"))
> +               return &mhi_qcom_sdx55m_info;
> +
> +       return (const struct mhi_pci_dev_info *)id->driver_data;
> +}
> +
>  static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_i=
d *id)
>  {
> -       const struct mhi_pci_dev_info *info =3D (struct mhi_pci_dev_info =
*) id->driver_data;
> +       const struct mhi_pci_dev_info *info =3D mhi_pci_get_dev_info(pdev=
, id);
>         const struct mhi_controller_config *mhi_cntrl_config;
>         struct mhi_pci_device *mhi_pdev;
>         struct mhi_controller *mhi_cntrl;
>
> --
> 2.56.1
>
>
