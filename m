Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018563;
	b=Vdl6LmcOw++GjJOZZApAgakOnmW0oD7ZcM3EB0n1ns4we6xA93hw5aBrst9HMaCVLLcJ
	 w12sDYvjzbWfzuBsfHqO3Nf0lsmIcF0zh/ZIQAI/W3Dmwb0B80jI0Zu+EsYoYQrglKpOi
	 gN73SopFs/uJe6lpxTZvkNvLBuw3qFY4lMtQQX787diLLXoDJve/TDiCM4Ewt3Iz0uI2W
	 kB9FEwAteYJXmVF8YnIWyyC6psSalrOpyzj2euVMVxa8rkFtgXxYbhW9yr951KbHqvOgJ
	 D8ep9rLNgP988lyWH3a/3WkRcj1K48e10+8gs+p87vblB1E01VBJUKspMzKoqjkAyDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018563;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=376FnHpZwb4aGUgIzKTP8aQnCB0Z/C4vddC4Ur8MP6E=;
	b=JjddmGUuKnThsDe9sSilcMPK8Kflj8T+Qk472tclw4e3y0QMyX/RyOym9i0N4YxnuNJ1
	 X5r6IgmOgnKlo2HOFdspP/aGgIey2AVyTBBiGr9nJh9mM7MBm6inaRY4uEIZG9d1zvcfH
	 o3eZNTKSKkGsdE0Bi35a2atoAGEhgU2WQIVKAS11xK+dRWAS15d0P8UqZIpOnh563t2QG
	 5vTyxde1HM6HHHZTJH+yS0EO+HVq0p41/3IE5qYowTuTx5f25t8CzI5tEB5gZCgqRUctX
	 5O0wI2uEEo6n1hjyj87qC5BOuESFGT9CDTN3QsraPEXjW0URt3PJxCjVyIKb//CXBDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HTdlNbFq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EHHTp0S5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236F9606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 236F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HTdlNbFq;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EHHTp0S5
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pNDU514271
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:36:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=376FnHpZwb4aGUgIzKTP8aQn
	CB0Z/C4vddC4Ur8MP6E=; b=HTdlNbFqU22xVfGcFDurbDyoMtXE3Nx4fx8xSCOL
	wKFi2aBwgDodkqgaItdrDf5/ziribEpTuEqxUYYobjDvp/rhBGabzHpl/2mptEjT
	FUqwUK/DLm4CDTQDM+WlkjJBp8qzjxK4Abdx2VCT2iEeKL2VyWQp1ppfb/c44XC+
	EA/TyMTk0QwZMQDccDbO/+0W1FOF+81O/i6r1MzDi9eXPzfJ5WFBn2j9ZpvhJ5t+
	98U2ecPKSlqickd7QxhCVjDrEEtsWySDtTJPSyMte9+vubth9AiROcl/lRXH3QT0
	R8+H08XFkV2PC1Ia5zQcTxA9VwBPlYv6uev/MqKb/qSB0g==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqy53jk51-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:36:02 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d6036854so3669014c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798018562; x=1798623362; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=376FnHpZwb4aGUgIzKTP8aQnCB0Z/C4vddC4Ur8MP6E=;
        b=EHHTp0S5ayFApmMlBhq7SVfRa1NWp0e8Cf2j68+TkwGEa/hc71htwbAqp3BD9FJ2KJ
         8aF5fdKk+VtEe4gF56l8Ca53aJXiu00VQEUrR68oyP/WD4sV1ESau+rSg2P7CiQ1/pyF
         5Yiq1KgoO6t9EgmGm17hpveyrGhSNRpOUNfncxpAAkcyTBqdz5ZpOfNu5n12niSpjLvx
         IOM2GMT5DSEwAC6zov7ZwHEbIzH7mGfscaDUbUwF9RqF5+J2oNeU8pNII5ZVoLfVhm9e
         TpG7WualUSGDxLs8dSwkXE6fasU0W0GXz5Ydwq6v+XhGDuycwRH2eoCYib5GyEeuLQnD
         JTAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018562; x=1798623362;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=376FnHpZwb4aGUgIzKTP8aQnCB0Z/C4vddC4Ur8MP6E=;
        b=rGSl+fAoIvbhHx9PUr9ts32cT2l3gTUWWEFek1TrjgHag7Bvxrkr2EgbytofoRXwQd
         vcaSoRsBFUHOmo/ROgEWFTvut95k8fyOVhnbfTUM8gTWL8p+p/sLa02hW2p10sHHpZr5
         o/QcYqxpkio742LfReYtJbeOwY/7fd8N+6ZUbb1toAx33GETF2T9woCWrdHJBzu9ui8u
         mee3lDrNsgIXrKRZgeZ+4YFNNj25Rwuc9AYVfGZ5vx7YK2Yud+lhsvzX0gnOqitGGF6J
         aDgKGoVlRtPfCswcuG9Uonik6tgXdNQ7v/A7UuquTzruVu/RIxsV2xpaHhMuG3FaTgn7
         ySZg==
X-Forwarded-Encrypted: i=1; AL+hErGwEZa5xNMoYupP55ImlEMecfyflAON4RkusEJ82NE+fuvQ3kuMvv6AKZCyRpAOdplFqQxC1Rjb4UOX7Oo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMVMlQ3dSHDMpMuzfKenjNyBf0GdrLyILDqT/BAdisSURbNEFn
	8mwIDlWKlmSzZJbKnP6lk7LAy3IvXlpQvMwa3nzGQU6Chy3lRJYg54tbA4sT1kO9soKDk5WSzCo
	CR8AfXLix2C65GKFllsV93bL6C7BW+IKm1uTk7HaIq4TZrH/93SUHjZPTblC0tJyuZww=
X-Gm-Gg: AZFdTZdzjMBGMv9dCMHNb9oBRxgVHbPVf4t/WcfI+uuJOaV3gK6yYQJaICUdrzxJ4v7
	5hbeVQuxQRPb3XHePonU1bcMhZ/eLibnsqZIovc2nSDvlJSjmeifBTNDlVc5LCRxpPNBp2rT5qA
	AVt+rAenjGMocxHCb0SvyV6pjTMJt91LRxy6CLwq0nsyot/lCDUaFQoEocJnq9zy/2ZwUyEuCWb
	MZxQwAwilxCiCfLUT/1wtcqyKz9IlckFQgBF0Fe+PyEtKrcDPinj0afh7Z3TEEx8B8+hgsb6anA
	g1rZcN3LnliJsR8f99hlr1k6h6vdZ1KhTWrl56z0owfI4/ryXW+qpE2rFdt+EvXFNtimsc2YPGW
	eOci/jDBAM/24d68mBxOh0MRMSi2Ampons47c8SgY9gbu8gSgcsaNfX+Pbn35+JEu3PdffOPWPr
	2vzuWlNUHpvQbuwc6tUOmLKtht+i5xBHEC6w==
X-Received: by 2002:a05:7023:c9da:10b0:1b6:2f11:662 with SMTP id a92af1059eb24-1c9b3734733mr4480223c88.2.1798018561364;
        Wed, 23 Dec 2026 01:36:01 -0800 (PST)
X-Received: by 2002:a05:7023:c9da:10b0:1b6:2f11:662 with SMTP id a92af1059eb24-1c9b3734733mr4480183c88.2.1798018560727;
        Wed, 23 Dec 2026 01:36:00 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm39148066c88.13.2026.12.23.01.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:36:00 -0800 (PST)
Date: Wed, 23 Dec 2026 01:35:57 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org, Frank.Li@nxp.com,
        s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
        linux-usb@vger.kernel.org, imx@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        jun.li@nxp.com, advaitd@mechasystems.com
Subject: Re: [PATCH v4] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <ayuV_d0lLVbgJSVA@hu-petche-lv.qualcomm.com>
References: <20261221072544.4187664-1-xu.yang_2@oss.nxp.com>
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
In-Reply-To: <20261221072544.4187664-1-xu.yang_2@oss.nxp.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX78pSns0ocVW6
 uHN3A6NM3SDNnEeAatyXBU2n0ExbdeH+jNxfbNTwAjGLw/Mdq+/CFzxB6r5RinCI0BGBHzjpFOq
 t/jH9oO1X7WYq8KpP3Qo25/hQw4pH1vhsgDDZz2lynhmsUGq03/r9RGbzquk1trj4GlJiFV9WwH
 0o8gztPA/rX5jMNeNVayrXvfZKgvPQ4WhDQ8iIMaENR8YYWLf0G7WKRSPOVUwVu9CIV9x+GeGs1
 nkDx264dpd4FiAgR8Bo+BQZPVPVsQ1A8fj9tnJ82QVLMaMD0nlroi/md4jchbb/ER3KfJgj8jcD
 23QEC46q9BATsXOBCWzEbMake2t7okn1Z+VyqgNA+sWRqzPj6ocBssvck9zCSbm7FEqW91mR0Cd
 4yNEp90Vmmxm0LfSQUa5TQP+2aD18/8RZCET0MDpsG8p0z2B1fWv1oJBE/3CRSwPrzSzPZGNi8W
 32y9rbqkmYsIHoPWstg==
X-Proofpoint-GUID: rl7bgxVL_FNap0YM9VybN9riHCMzfBqe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX8PT1J7uPFnBz
 f6oiojsKUryvR3fBhLQA3+OT+w8cl7mJzwJLriliLz6jPwCPggkseUbeAW5E7HFsiTA7iYhN99v
 407wAKjGTP7vYckbZCgpErQFiY5+46U=
X-Proofpoint-ORIG-GUID: rl7bgxVL_FNap0YM9VybN9riHCMzfBqe
X-Authority-Analysis: v=2.4 cv=Bt8IUoX5 c=1 sm=1 tr=0 ts=6b2b9602 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=hEdfcAjkDTFuX0a5:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=8AirrxEcAAAA:8 a=1sDxc9piAAAA:8
 a=EUspDBNiAAAA:8 a=7l2gB5CsgU559HODsBwA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22 a=ST-jHhOKWsTCqRlWije3:22 a=SbZ2-jNbB10f3ECG57Fo:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036

On 26-12-21 15:25:44, Xu Yang wrote:
> From: Xu Yang <xu.yang_2@nxp.com>
> 
> When the host controller loses power during system suspend, the port
> state is not retained. After power is restored, the port starts in the
> Disconnected (RxDetect) state instead of its previous Enabled (U3)
> state.
> 
> After the controller is switched back to host mode, testing on an i.MX8/9
> SoC shows that it takes about 2 ms for the port to leave RxDetect and
> enter Polling.

At Qualcomm platform, if I assert/de-assert reset to controller during
system suspend/resume, I can see your results, it takes ~1.8ms for
port enter Polling after set host mode.

After calling dwc3_set_prtcap(dwc, DWC3_GCTL_PRTCAP_HOST, true):
DBG-PLS usb3 port1 t=+0us: 0x00000280 0x00000280 Speed=0 Link=Disabled PP
DBG-PLS usb3 port1 t=+309us: 0x000002a0 0x000002a0 Speed=0 Link=RxDetect PP
DBG-PLS usb3 port1 t=+1774us: 0x000002e0 0x000002e0 Speed=0 Link=Polling PP
DBG-PLS usb3 port1 t=+25951us: 0x00021203 0x00021203 Speed=4 Link=U0 CCS PP PED CSC

At default Qualcomm platform, although we power off controller, the register
content has NOT lost, it seems there are retention logic for it.

> If xHCI is reset while the port is still in RxDetect, the
> port does not issue a Warm Reset.

I have also tried this, it is common behaviours.

- PLS=RxDetect before issue HCRST = 1
t0: PRTCAPDIR=host written
early: t=0 PRTCAPDIR=host, RxDetect at +357us, dwell 0us, HCRST written at +358us, done at +2801us (ret=0), traced until +52803us
early: usb3 port1 W t=+2us PORTSC=0x00000280 0x00000280 Speed=0 Link=Disabled PP
early: usb3 port1 W t=+357us PORTSC=0x000002a0 0x000002a0 Speed=0 Link=RxDetect PP
early: usb3 port1 D t=+359us PORTSC=0x00000000 0x00000000 Speed=0 Link=U0 /* HCRST = 1 */
early: usb3 port1 D t=+2800us PORTSC=0x000002a0 0x000002a0 Speed=0 Link=RxDetect PP
early: usb3 port1 D t=+2802us PORTSC=0x000002a0 0x000002a0 Speed=0 Link=RxDetect PP
early: usb3 port1 A t=+4756us PORTSC=0x000002e0 0x000002e0 Speed=0 Link=Polling PP
early: usb3 port1 A t=+29085us PORTSC=0x00021203 0x00021203 Speed=4 Link=U0 CCS PP PED CSC

- PLS=Polling before issue HCRST = 1
trace: usb3 port1 B t=+0us PORTSC=0x000002e0 0x000002e0 Speed=0 Link=Polling PP
trace: usb3 port1 D t=+0us PORTSC=0x00000000 0x00000000 Speed=0 Link=U0 /* HCRST = 1 */
trace: usb3 port1 D t=+2355us PORTSC=0x000002b0 0x000002b0 Speed=0 Link=RxDetect PP PR
trace: usb3 port1 D t=+2357us PORTSC=0x000002b0 0x000002b0 Speed=0 Link=RxDetect PP PR
trace: usb3 port1 H t=+20006us PORTSC=0x000002b0 0x000002b0 Speed=0 Link=RxDetect PP PR
trace: usb3 port1 R t=+104958us PORTSC=0x000002f0 0x000002f0 Speed=0 Link=Polling PP PR
trace: usb3 port1 R t=+110374us PORTSC=0x002a1203 0x002a1203 Speed=4 Link=U0 CCS PP PED CSC WRC PRC

I was wrong before, it looks like a common requirement that we need ~2ms to
wait PLS for Polling, and Polling status is the pre-requirement for port
reset when issue HCRST.

> 
> This prevents the link from recovering because the USB3 device may
> still be in U3. Once the port enters Polling, it sends LFPS.Polling, but
> the device does not respond as expected. After three Polling attempts,
> each taking about 360 ms (tPollingLFPSTimeout), the controller reports
> the device as disconnected.
> 
> If xHCI is reset after the port has entered Polling, the port issues a
> Warm Reset and the link recovers quickly after the device responds.
> 
> Note that the link keep at U3 in system suspend state because the analog
> circuit of PHY still remains powered on i.MX8/9 SoCs, while the digital
> part of controller and PHY are powered down. Also between the controller
> and PHY, there is an isolation module which preserve certain signal states
> before they are powered down.
> 
> Add a 2 ms delay in dwc3_resume_common() right after PRTCAPDIR is restored
> to host, since that's where the issue start. This allows the port to leave
> RxDetect so that a Warm Reset can be issued, avoiding an unnecessary device
> disconnect during system resume.
> 
> Closes: https://lore.kernel.org/linux-usb/CAAPs2HRD0tdyT8sz2phFUQhkSPQ_nx7+GSA=OimAqV4kxcyoeg@mail.gmail.com/
> Tested-by: Advait Dhamorikar <advaitd@mechasystems.com>
> Signed-off-by: Xu Yang <xu.yang_2@nxp.com>

Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>

Peter
> 
> ---
> Change in v4:
>  - Move fsleep() into dwc3_resume_common()
>  - Improve commit message
>  - Keep Advait's test as no big change
> Changes in v3:
>  - Check dwc->xhci_power_lost as suggested by Sashiko AI, it's more
>    meaningful than previous check condition.
>  - Drop the addition of the needs_full_reinit flag in dwc3-imx8mp.c
>  - Use fsleep() as suggested by Frank.
>  - Add Advait's tag
> Changes in v2:
>  - Rebase to latest usb-testing branch
>  - Add it to newly added dwc3_xhci_resume_quirk()
> ---
>  drivers/usb/dwc3/core.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index 46d793d20576..6b8c3d35bbc9 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -2713,6 +2713,14 @@ static int dwc3_resume_common(struct dwc3 *dwc, pm_message_t msg)
>  			if (ret)
>  				return ret;
>  			dwc3_set_prtcap(dwc, DWC3_GCTL_PRTCAP_HOST, true);
> +
> +			/*
> +			 * Give the usb3 port some time to leave RxDetect before
> +			 * the xhci driver issues HCRST so a connected device in
> +			 * U3 can receive a warm reset.
> +			 */
> +			if (dwc->num_usb3_ports)
> +				fsleep(2000);
>  			break;
>  		}
>  		/* Restore GUSB2PHYCFG bits that were modified in suspend */
> -- 
> 2.34.1
> 
> 

-- 

Thanks,
Peter Chen
