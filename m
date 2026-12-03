Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286072;
	b=gP8RF1cGRm9GcPwKyRedOHPV3Iu2yqqpPHAcX0FZTVD67aSIhWXLtHEJybUP91K0uLHL
	 Dgr7m/OZsAwFceHRdo3ZmLVKOqTGxwah6VXVSaCOWKu2DrZw8gmjnpf9k0L6i2+PwVqg1
	 r5I6LAnyP/2WCtr/wi7MY6k554SCHLsj3ZLq2m6iqtfHXFvJyjN/GbX7kM/MDkcvtrEwv
	 YdHXGJlTk55WBbr3CZItd6Lzo47VS6dyNjbOPTj01yoeWeXAioHtnKCb+4CopSPUazpPo
	 m9mfhjc5f79Y8Tc730OhXARAutbe2LwuJeO7nV2VO7oqRw111Qnf6C9DOn2Jub8bZZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286072;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5ZKA2pg+sIz0iwa3NcZ3jB3HKqfsd6edNUZgm5gcEm0=;
	b=oCArOIMZEYC6vIZb+pu3dzFc+I1X7zLzIXQLlaMxSjP21FigKn8qbye027vOmOOomupL
	 m7mf4qxdbJEUqxHX5UneDkEbLZ3rJaTvfvN9I4kq9gtlaqOJzsm5Z5PvPpnpRT4fTCya6
	 VEGKSrydzNqBHMpCZecMsfzOhQ3CcmrEOzDFzDf7RwA0a+WBublZiYm+iR7/dvsqyUZyp
	 1OcnaKyF3g2efBzmnsRPgkR54LNhmEeGp7lwYbFtwfWw8Hg8tMgOn890CrsBMCMMk1+pL
	 6vQghnT17U0xGU/S/n74sJe4KOFGpfsc5VSBKFnmOp7xl9oKsjqRyvZaZ2ieFCjblqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZXkZ7qH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SPe2XEZ+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7A7606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C7A7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZXkZ7qH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SPe2XEZ+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B37mveW3263693
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 08:21:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5ZKA2pg+sIz0iwa3NcZ3jB3H
	Kqfsd6edNUZgm5gcEm0=; b=pZXkZ7qHaL73jw8p6sc4IYgiHkfCpL8kS2ZI42vI
	BTrPiglN4J7EF18a0sNMxKPbqFOXIxsiszNrcjp/ByihPS6XNqyxE/RvV1kqkUUa
	sa3f7l0TfdRjeErVYnJsBaOm/bHungoWeC3P72QK2tCLKv3pa2x0KTkbZkgntpP+
	9uX8lPC4bCCCFH5IdIif1/VJaKNOOurpH7YekdUvnRXpxyGe9dE3IzRDjo3Jbkzv
	4t3M93348rmdnRm5KBJxkTkhX+DVTZhVPhqsgxkekYEqJ7JECO633/YIvqzji8pA
	9NpkR4vNikuCoG5LZRYlAwY94vHCQ914eV3qMCddP/xi9g==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c984f0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:21:11 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b56c696405so10094409c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796286071; x=1796890871; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZKA2pg+sIz0iwa3NcZ3jB3HKqfsd6edNUZgm5gcEm0=;
        b=SPe2XEZ+O8VvRSQ6HRM14TFnsd6S3dYifmaqgO7EJzI8l9g0fl7pGRdbl1JltTWe/g
         wJrGLzfS0+tdmNjEsMYprGc99KNTVRYkymlCcyyaz7O6xZfk29fzwXbg7QRv3V0clvSC
         uEHQLzNmK08rjbcTyvOoU30esrgNH6mUnNa9vcx4oP+IXzCR95olI6EXcNdJEA+ieFTO
         oTO6Znm2ch7FPSJvPHkg2JZ/zjrfqWnIiqDPZz1/Zf/oEcyqjFfypHZLtqg42nk7TpR/
         7EhptlnrCuRu7DS7uaETAxixdC0z/FUUXyPb2omMUVu+lTRfdB5aPTC6nFX93z+SvQnk
         PYyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286071; x=1796890871;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZKA2pg+sIz0iwa3NcZ3jB3HKqfsd6edNUZgm5gcEm0=;
        b=GmC+e5ueTiIwPvI0xcmvyQor3J/AJJW4hmamdEDFy4ZNdT2c4ADO9K3e8urdZx2KT6
         QvhuknUuK5DYCbl3PPJfH0dmxStzRlKNtYxD8XVFy1HqCaRMVoSCGvKy9VoHQu7tJ42E
         w2RaCoRQl51XwGRuKokp+9hUWxfXVEHRA3sMHFH3FH0tfV7b6WbBjDESKjM99PQmi4yD
         YVfW2wuummH4fALfetUiApjNOu2fDySbQ4bgjhSENR2XIVQxvn/70c4IvTb46XbV0pV1
         7/kckQ8Yw97ikx0iPfByGz4OLa+gl3oGpdgMTsm+SzgvjG1qOH1EUY8aX1ZA2SzgpHxo
         cc7g==
X-Forwarded-Encrypted: i=1; AL+hErGm6Sc3KAXV3u/L/pf171JqFIHRdZxk1uroLkom7Dqe8nA+sla4GLO9RSVMI+jdO2gEnSxefrOnG2iFDYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XQ7UPaMBbR2gI6A0BbM8imosibGyRDhF7osLKflult0sIG2C1
	RViiXZUWpVgLIrjXvZVqDzlLgbvlOh/uD+VSRfL8Nea97PJHBtkskV8RF55QcCoiLfG3KbtNnJ3
	ancrQdvyJ5GITw0JKBxyEbuUjWiOIKep0yXc34i5mnMEqL85UTuJQGf0/iI6cxNqZh+8=
X-Gm-Gg: AZFdTZfDadzxH+gfhAp0dD5QpWDAjYwBJcmjbJX9naR3He4JDTmrELiuM9+CEI6DshS
	3scPrXxcuUGoB9ILXQ647wT2VQG9Ig+ygHZb0cXlJ04j7x9K9MYz33k0ZcggOCcVZkDPYUBxHQt
	LcEd1k4ov8v12U4KRPSROQV/5hpyJPkeTQWXWpCT+bBiz7VqwlCsat5dHHi8LArUAHuD5rMWrgF
	wADuWgeDQhqk+PKaQpZ9/j3xNgpF3ZVJW/QZgDWkKasMNtrB2wOrQQxeFYw9YocpQ7f7XF+GnP/
	gv9AdZ7WR9UJ3ENW8exSWq1irr6KN+y4CXCF7o+jXjFH6VuC+nssxSZL8Ua+TvCLgpcCzqH/pLk
	b0K1SlpWvJc51TMq7UPBzEB0yPHqOrVIqMMUiv+6yFPceIYQYa0DZZ5kEdzd1vN8o+X7FI7dMRC
	yOyzidUCfb3fV5W8+QGaic+w==
X-Received: by 2002:a05:701b:240b:b0:1b5:c1c7:6a4a with SMTP id a92af1059eb24-1b5c1c76b44mr5889496c88.25.1796286070654;
        Thu, 03 Dec 2026 00:21:10 -0800 (PST)
X-Received: by 2002:a05:701b:240b:b0:1b5:c1c7:6a4a with SMTP id a92af1059eb24-1b5c1c76b44mr5889453c88.25.1796286070070;
        Thu, 03 Dec 2026 00:21:10 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm157759766c88.14.2026.12.03.00.21.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:21:09 -0800 (PST)
Date: Thu, 3 Dec 2026 00:21:07 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Joonhoe Kim <26rote@gmail.com>
Cc: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, heikki.krogerus@linux.intel.com,
        abel.vesa@oss.qualcomm.com, abelvesa@kernel.org,
        wesley.cheng@oss.qualcomm.com, krishna.kurapati@oss.qualcomm.com,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com,
        neil.armstrong@linaro.org, val@packett.cool,
        balaji.kalkonda@oss.qualcomm.com, tvlad744@gmail.com,
        effeffe99@gmail.com, prashanth.k@oss.qualcomm.com,
        yongxing.mou@oss.qualcomm.com, tapas.rana@oss.qualcomm.com,
        vkoul@kernel.org, linux-phy@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        jack.pham@oss.qualcomm.com
Subject: Re: [PATCH v4 0/2] usb: dwc3: qcom: Keep USB 2.0 working in
 DisplayPort-only modes
Message-ID: <axEmc_IxQd70AERZ@hu-petche-lv.qualcomm.com>
References: <20261119124558.1548-1-26rote@gmail.com>
 <awT6qwRVeAuPRBth@hu-petche-lv.qualcomm.com>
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
In-Reply-To: <awT6qwRVeAuPRBth@hu-petche-lv.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b112677 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=QX4gbG5DAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=jp54ifPz931SL2GrCewA:9 a=CjuIK1q_8ugA:10 a=vr4QvYf-bLy2KjpDp97w:22
 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-ORIG-GUID: XU7Hw1d51OzjT1fLGRRCfb_ms0NLVG7h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfX2U6nKaC63vDK
 l3X36uKSLCKNuQV2TJ6npH19JmoEkDXUnj4qrkrgNIufWMSrqBNYNKFyVHM/nxKJ46XUD2GIZxU
 zWoiPH0jYCagN+PqZIdSL581ghcSmL930RpRet4JBAmvjCKn3APQgyBgAUEdpTJO/urw0gmz44b
 SHCb4b+ovFtOA2cVPqGHdwTFkqFbifmYINDrcEJx5wUapjreoEr5hsCd+LvoZ7XqqtTPo+ltJKG
 UnR3xZTGmhgQtiyOtfyY1NeUG/pr0OMC2j0Em4zMxwPfvhcxFLQyIa0Ve/QAYfuzdZXtz5LBacu
 Q+cwPeUECFg7TL/PBNTasNknyE9bLaAmUplk06sWKWZgY14v9aWzNgfiz/wmxzT4FJPi0ucM4Lt
 u8lcTybDDbGHQK12PEIrly71vc+EuOiNrNB50cq6yBUaLAD8urk8TZyyawdVn4L946mHGH9bnmY
 haOXprMVrir/cCrmFkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfXyo6dCDh5h0HC
 giNDoFpdX2PcWYhOMcHSPGG0Gu9yNt4kbFasnXVBv2sAdn+3WHaYSogO+FQXHtBZT4MlRYvi8c5
 m+PKajT2Pri1MKaRHIK5i+IT3ZnEw18=
X-Proofpoint-GUID: XU7Hw1d51OzjT1fLGRRCfb_ms0NLVG7h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030033

On 26-11-23 18:47:07, Peter Chen wrote:
> 
> Thanks for explaining the trade-off in the cover letter, I may
> still prefer that the PHY notifies the controller is better, for
> the reasons below.
> 
> - The controller may not know well what the PHY really did or is going
> to do:
> 
>    qmp_combo_typec_mux_set() has its own policy. It does not
>    reconfigure while DP is powered on, and it skips the switch when
>    the PHY is not initialized
>    (drivers/phy/qualcomm/phy-qcom-qmp-combo.c):
> 
> 	if (qmp->qmpphy_mode != QMPPHY_MODE_USB3_ONLY && qmp->dp_powered_on) {
> 		dev_dbg(qmp->dev, "typec_mux_set: DP PHY is still in use, delaying switch\n");
> 		return 0;
> 	}
> 
> 	/* The mux still receives Type-C events, even if all PHYs are uninitialized */
> 	if (!qmp->init_count)
> 		return 0;
> 
> At above cases, no switch clock from PIPE to UMTI is needed.
> If qmp-combo calls the controller right before it tears the PHY down
> and again after it brings it up with the new mode, the controller does
> not add wrong or useless settings. It uses the UTMI clock while the
> PHY is being reconfigured, and goes back to the PIPE clock only if the
> new mode has USB3.
> 
> - Once DT ABI is added, it combines the kernel code with DTS. It needs
> to maintain both DT property (graph) and kernel code correctly, eg,
> it also depends on the layout at pmic-glink node. If using PHY notifies
> controller solution, it adapts for all related SoCs, and no dts
> dependencies. 
> 

Hi Joonhoe,

We may want this feature to move on since it is important for USB/DP altmode
application. The similar solution at Rockship seems to settle down [1], there
is no more comments from both USB and PHY maintainer, would you accept
the notify solution from PHY to Controller? If you accept, do you want to
implement by yourself or could accept that we (qcom) implement it? Thanks.

[1] https://lore.kernel.org/all/20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com/

Peter

> Thinh, What's your opinion?
> 
> Peter
> 
> > 
> > On Kaanapali the PHY becomes a mode switch with Balaji Kalkonda's
> > DisplayPort series [2]. The controller side for that SoC is a DTS patch
> > sent separately to the Qualcomm tree [3], and Tapas Rana has sent the
> > same for Glymur [4]. Neither should be applied before patch 2: once the
> > controller node has "mode-switch", pmic_glink_altmode defers its probe
> > until dwc3-qcom registers the mux, which only patch 2 does.
> > 
> > Patch 2 is on top of Filippo Falezza's "usb: dwc3: qcom: Restore UTMI
> > PIPE clock on resume" [5] and reads the selected clock back from
> > QSCRATCH, which loses its contents in system suspend on SM7250. [5] is
> > still under review; patch 2 will be rebased if it changes.
> > 
> > Patch 2 adds "depends on TYPEC || TYPEC=n" to USB_DWC3_QCOM, so with the
> > arm64 defconfig (TYPEC=m) dwc3-qcom is built as a module.
> > pmic_glink_altmode then probes later, and a monitor attached at boot
> > depends on Yongxing Mou's "drm/bridge: aux-hpd-bridge: replay last HPD
> > status on hpd_enable" [6] to be detected.
> > 
> > Tested on a Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with the series
> > backported to a v7.3-based tree that also has [2], [3] and [5], with a
> > USB-C monitor that has an MST hub (two displays, DisplayPort over four
> > lanes) and a USB 2.0 hub. On each of 5 plugs the controller switched to
> > the UTMI clock 1-2 ms before the PHY switched, back to the PIPE clock on
> > the next USB state, and the monitor's hub enumerated. After each of
> > three s2idle cycles with the monitor attached, both displays and the hub
> > came back. Plugging the monitor in during s2idle woke the tablet. The
> > mode arrived after the glue had resumed and was applied right away,
> > before the PHY switched (once with each clock selected beforehand); the
> > path that applies a recorded state on resume was not hit. A USB-C hub
> > with DisplayPort and USB 3 kept the PIPE clock, and a USB 3 stick on it
> > ran at SuperSpeed.
> > 
> > Changes in v4:
> > - Patch 1: add Reviewed-by from Krzysztof
> > - Patch 2: mutex_lock()/mutex_unlock() where nothing returns early
> >   (Krzysztof)
> > - Patch 2: leave the probe code as it was apart from the new argument
> >   (Krzysztof)
> > - Rebase on next-20261118
> > - Link to v3: https://lore.kernel.org/all/20261112113838.506-1-26rote@gmail.com/
> > 
> > [1] https://lore.kernel.org/all/avZ7-Ax-_VwcJhYG@hu-petche-lv.qualcomm.com/
> > [2] https://lore.kernel.org/all/20261022-kaanapali_dp-v3-0-b5ae8e6083c3@oss.qualcomm.com/
> > [3] https://lore.kernel.org/all/20261112113921.1143-1-26rote@gmail.com/
> > [4] https://lore.kernel.org/all/20261117113834.925310-1-tapas.rana@oss.qualcomm.com/
> > [5] https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/
> > [6] https://lore.kernel.org/all/20260803-drm-usbdp-preboot-v1-1-2539b362be00@oss.qualcomm.com/
> > 
> > Joonhoe Kim (2):
> >   dt-bindings: usb: qcom,snps-dwc3: Add mode-switch
> >   usb: dwc3: qcom: Use the UTMI clock as PIPE clock in DisplayPort-only
> >     modes
> > 
> >  .../bindings/usb/qcom,snps-dwc3.yaml          |   5 +
> >  drivers/usb/dwc3/Kconfig                      |   1 +
> >  drivers/usb/dwc3/dwc3-qcom.c                  | 150 ++++++++++++++++--
> >  3 files changed, 143 insertions(+), 13 deletions(-)
> > 
> > 
> > base-commit: e8017d29067fd1310a65c3494ce1a1b492adbac6
> > prerequisite-patch-id: a793fca7329dac964c21459f8d7a8b003d36d84d
> > -- 
> > 2.53.0
> > 
> 
> -- 
> 
> Thanks,
> Peter Chen

-- 

Thanks,
Peter Chen
