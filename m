Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658504;
	b=sDjUpOmdVumPsajzCxWaSctS6d/X6EV8jiCAeivew9c3EfmzbWjWSfNlZw/jDkQRLik3
	 5O4YSdOVvleUnQOFk0KaxblNt5UtfDS/D7SxSHH1mzhPXyZUJFC71K7CQAL80FB48SFnu
	 u+cRNgnxM9y6xuxmGXoZ1UbmiJFCc6r9nODrVsGwMwglv1cvqxLoXhpBnmTwoEIalsdU5
	 re9AqlM7H20kkFHW9HUOqpRdWXzOO6yCIYT6N0LoidSSSWrJmVAD4S4OMIK+wVxv342cI
	 X6R0r3CphwnjguO28xcaa8Z5UILRgl3GrUcefliwTmwOMqQaqYoZ7Vcu69YAP4iHFZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dc9cSDvzP6q9/lZ8AaRJ8DDmnh6RuYuRFY+bFtkyYrw=;
	b=2gMhtxWnNifDH7FTcZrec6RvLWMYFe0Kxc6QWSX3UeffD+lyXwVNS6F1Wl933ByIyjwp
	 BfVhrEpiW/sc41Rzgr8rzgj4EBaM4kznFjNpZLhrSjheEHKNx+u4sS914ZGVBp5nJKp0g
	 p/aPMPKcKIUvYuO0B7cOPSlfYRrLomBGMdrUKQDNC8ds3mXztHiItPTl8hNqpadmF2PE4
	 VxKJZZqPasVjMbh11HW7zlfo3cKX+0IpxcNWpqwL3HHw1ugyx1NanAunkjUApanT5JwZD
	 oofktkPKCgUH7B9tq4ldoGl8F6DWB9NH5hllRn9gsq+U8UfktZCPfx2ZWu9gVZ/ak8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FZOe6/eA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H0GMYthR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA626606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA626606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZOe6/eA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H0GMYthR
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2l7ke263213
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:35:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dc9cSDvzP6q9/lZ8AaRJ8DDmnh6RuYuRFY+bFtkyYrw=; b=FZOe6/eAfvRRgY0/
	yaRiSIxwPQp5RXI8SSOOSxZsAV5iHGKz/1kPeKO64BTm3y/u43x29nvkYqIn1Ch/
	rhPkN9CEBfKRMdG4BAOIDXNmnGjkQkt7XpCN6cSymwpiXpexJBHgaP/06L/eK/3b
	U/YEFP6EKzRkYV/ENO14giQLmg+eIz4ca/gbnc1F7qu7woFX0hF3Ip8uNoLI8/hL
	g+K0+/gjnajbxal2oiRLUhC7j1o0cQ82Of9Ba87UnEajVsy2kvB1F+FH84lTMAad
	Z04wxkOPLtXSUNEtqsrXdcbhxKYtHbyZ8iLyn+Zc66eLJa+k6V8hBzu5soaxFZbK
	NGt5NQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmerksv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:35:02 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b3b7d66416so41384287b3.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797658502; x=1798263302; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dc9cSDvzP6q9/lZ8AaRJ8DDmnh6RuYuRFY+bFtkyYrw=;
        b=H0GMYthR/uMZJwhLnwtD/WZl1WBkpYxO9w5vdSiz+c27CV6AjpxCQ3dSALLDpTBeIV
         shKt4ZEy7Ky7Xcwvul6gXM+5oX+bFLLmPh5FfQTQrcDQv3MHf0LW4sRsaKl33zg4VSXj
         8l2Feoz4u74Ba+8B7FiIkeGm44y1qPJhhGIOp9QyQc1exdeFD6ZFOpcRJWO27/EdcYTx
         MGCGfXFEMx1rCY6YA3GvWXdlESh79h1r1nLZ+cMfTCS0/4j6d+9hHkrPpdmd4P0IIXgz
         HMGhqlkU5hGqUmn7uYFgRCybGhPvLaQvfmiYMxEuN3ec7onYguxIeAYk2j9GnlMUahyw
         OtVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658502; x=1798263302;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dc9cSDvzP6q9/lZ8AaRJ8DDmnh6RuYuRFY+bFtkyYrw=;
        b=Tq3/chhi5AWpRoIqAnFr3DIHPf2ZlVxrJ1cc+52vuk/ssi+auoxJV2LIUvnCWRYP7y
         HQy8QP06EWlKqKjR9YYaV36dUkf6E0uvQ5ABXWDTtJFS/HvvkNhT/nrZ+IomCB4lZC/j
         6gF8CAoCPP57b91KkoOH1YKD4UxUOsvLctzFEunYXGQGkyaMP8sAthtJJXlErFDaH+K3
         vqAaht21GS2ZpXjLQ9R0dBBI5S9EinEN/F/p1l2IpPF6QzVQ5CXsBYdVovpzu3pYCqIp
         alAcG45ORPU/G9HlRlRsk0BcjUczOJvlIsCOv16uDxlMtDbCjLGUkLiRbJL9S5I5H8K4
         X56A==
X-Forwarded-Encrypted: i=1; AL+hErEVCvNwCm8/ZDTCQFKgJC8/dHjEJ6AL+3vzkRuC+ZeCKlazwj9D3gRvdFr4h2OzHT9PjDhmsUNzyzIod6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSSb2iuxcDNTjXgMCIGkx+UXlfqJpdrXoutsAOocy9Hc8qjYMw
	36FnlxKL/UW6kLAdIocJrEt5VJqptt9KAkUDad3UpVNvv7qHPPhWw/fEdNf/8PkEqMNk80kPzcO
	Sz1BfXIC8FSqFK+ESmxbSx6Fhy3pdeYZeYJJzf9boD30MSjEX5HWprPWkG4dcIeXVU0U=
X-Gm-Gg: AZFdTZfJWDLrnD+qtt7n2o7kF02GN/z9EM/a4YmTLgfx/rIDlBed0/WIrt6xHlm1n5B
	91/Hml5TiKCRs+dqmwHEr521lGOprlh/k+7JKpLHkGjwACO2LX2CpWftkDhW98Es1VQBiJDoGqd
	sBqpGRAus5/zpr+xms3YO0qojiC1ebOwpDm0Pxht/R6578XB4gcWsUuyrADxpiQrAfPLFl2zrhx
	QTA4yLHBOHNpija4RoOojz5WPR0Co4iZZUUbkNcQultEbvUdcF+HNQaNfYmk8iydtxxIozQGq+h
	MdfcGLkDT8pgmuFkiwrefAEnX3SdMGoG5RcfyuFfU17aF4TPUpRpvmuhE1u4rRfdStmYyR37Y25
	4lPJDCetEa0Tz/diOJNz6hodS2yOB3KGuoVLA0w0VnQEH7m/HJzkw4ECAojPlVvIBXYhklw4mMZ
	SlpoysNMrzKETCtKEyEGz1EMeVOMy+VxfR1/zb8aehLmaOF/UrSrJA40Q=
X-Received: by 2002:a05:690c:dc1:b0:8b0:d646:95ae with SMTP id 00721157ae682-8b8e4d86135mr2368817b3.18.1797658501783;
        Fri, 18 Dec 2026 21:35:01 -0800 (PST)
X-Received: by 2002:a05:690c:dc1:b0:8b0:d646:95ae with SMTP id 00721157ae682-8b8e4d86135mr2368697b3.18.1797658501234;
        Fri, 18 Dec 2026 21:35:01 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fdcesm4886087b3.4.2026.12.18.21.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:35:00 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Elson Serrao <elson.serrao@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH] phy: qcom: qmp-combo: Fix AON toggle register presence check
Date: Sat, 19 Dec 2026 00:34:58 -0500
Message-ID: <179765849852.99107.5765493967594283929@oss.qualcomm.com>
In-Reply-To: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
References: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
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
X-Proofpoint-GUID: QdVpvyAsFbl_9EJYDsSS3sd66sg9hwjo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOSBTYWx0ZWRfX7/xHRBJZX3B4
 jA0CEbhoC5/SzkTvyJ220SvtJaGP5JN0ck2q25vRri6nPsI8HrHNl04IHor9iWyPiBQsNxpxGKF
 1GbpIpEan2/1dVkmYpjssNLXkt031nGE6LY79jCwCzchOCTNoO+1CzFVRI95cbqjpGoQJRwtTk2
 eVIqFUskP+mxOQo4tV9xN4fmldNaSMnXA0E30rS7a2UAMrZjZtny02cocebUv9mp+fcs9kWh7gC
 4iOcjE7p9B8Vacv2LfX2xUVAkWJ4cNaZRvyljNZJ/sJJl6uTWRwpYJDXPclgGE5a5Xjwi3UXfvF
 lmjrFKF9aX+eMQ481922uIT7PThimT3MwGjmsr525rwUaOOzAToH0cIAkhbc8dPCEYi04X+Iy9F
 3ODL2JNbXbphhUT9UPPgE+07b+gvbnbTMRl0Ca55VZ4vZTjxEt1DgdD0MYQOFgGfP90oXz6tKDL
 hozziBsPlMIlbFbbXHQ==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b261786 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=3D7MTVxNr7XaWXFEu6YA:9 a=CjuIK1q_8ugA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-ORIG-GUID: QdVpvyAsFbl_9EJYDsSS3sd66sg9hwjo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOSBTYWx0ZWRfX419N0ejdEKcd
 kKY18+0/2vfKzWmL4DC+MEQxlMVhHyIm/Io291nRfnNPXQp6pg7ZMjpPtQsdZpoqkcxLgo+jicy
 8MyBDi5JJ1psea1tidW9COEC1CQmGsI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190019

On Tue, Dec 01, 2026 at 08:48:31PM -0800, Elson Serrao wrote:
> The driver decides whether to clear the AON toggle enable bits by using
> the USB AON toggle enable register offset as a presence indicator. On V10
> PHYs, that register resides at offset 0x00 in the COM AON register space,
> causing the check to evaluate false. As a result, the AON toggle bits are
> never cleared.

Tested in USB device mode (reverse orientation) on Hawi MTP. Without
this patch USB3 stays stuck in Rx.Detect and falls back to high-speed;
with it applied a configfs gadget enumerates at SuperSpeedPlus.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Hawi MTP
