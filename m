Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826123;
	b=4VD0TAyLjfBuzjM7R2UWo5Jp2wZH6n66GjtD/FxSZ0DnskaM45p4zwUG5z8WL+jqQt//
	 lUZV+jJv0ZmPvZ8xe/bEDStxIIK1hEI7K/FD+6YZSgnlN1WPZcai105uNeysDmZaUvW+V
	 l6BIcenD3fFRDKrEdd2NpAFlJU3hljiQW41SNi//CjfbMXMeJveR5P9Tnd4h9/9/WEO5s
	 QTewSgc5I/hGCcZdipUyEI9Vy5y+nqyjOkmRdeReaJ55NQKCcwr395JmnlHq44FyAnD6L
	 XHcn7SVg7OfaaONA4gNgCn6aQ33slMlnGK5b9aTlAwuZkjIlO1DTcc8uBFyiZVYS2Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=z5c4i2v3s9lhhltc1sdd+ZIihWwt0ERJm8ZvXghk/7w=;
	b=WVRYHDufa+oatB6tjn7pJmlNWDRAPXTzhAX0Aat365rH6ea5nkSc7Fkl8kMb0Ivun45r
	 jHHsqBfSTJacdDxkXywPzhGWl87iPYSXcT3g/hqk1N4MT3DXk+9dR8ZOAZVNf6+pL5B0n
	 Qk0PZcxp4NkZmRvtnd6g5REVN45VoSDzgwYuFiPhkCt2GHmdlRKXNU8vlYWXLFzD/PUT4
	 l3X/Wjsjx5Lu+JeN0pJUOwne5I5Tl2lfzv/kBrCRFyXsiF+MT5+By/QYP24fqP6Hj1vpK
	 Bs6VSdVDLTXueilFp3wbMm9DusD78BwMFyyG/qqp1Gps12J94ktsdW68c8EVctnx8TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d7vsvVhB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LiDRKrmm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96068606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96068606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d7vsvVhB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LiDRKrmm
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASlvE1101056
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:22:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=z5c4i2v3s9lhhltc1sdd+ZIihWwt0ERJm8Z
	vXghk/7w=; b=d7vsvVhBGFCAJikcMFUbXc+N6ypRfcxxFtZ/s53kdC1Gc6rqmCG
	2I6CkNa45eEXtVITSh1OV4eWuMjDJu0tKrAK9AjvP4vEsFVX07JNsKVL+62ZxauB
	Mh+thGC1xLZiTZ6ROhwG1qmOC2dPZFBZWqTErg0U65m7hgrRY5AB8nd3p9N4G02E
	7NCf803VdCSc0LvLFZXiGxcKiit6XE1xf2VYGu9bq2qSouSKhaEkYkh7bzn7jZ34
	XgA1Y6t5zoiEUX33wDT0C33eGM++JQxYkxrbKMqJR5SH5Q+UfCaPj0UPNUg+XsfU
	wSn5RSfyv8sWcOUV7eVLFLf5u2nD1ICAV8w==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh93u1k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:22:01 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce13fef9edcso536377a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826120; x=1797430920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z5c4i2v3s9lhhltc1sdd+ZIihWwt0ERJm8ZvXghk/7w=;
        b=LiDRKrmmK5lPy8eqf+s23eAR9YhxkOQlWplqoaHc7rKrvPgaqoWtlO3B4K7Y/3OYEd
         MO0G3V80esZSNhy0rTQwY8q0Q6zJloYtsIWReLPSiutDStwtuAXGq6C5hEwSWJsk3D1d
         XNM8XeOmGU+hUl7mCyET7e1wxJ1fK4Vaq//tCcgCD9KZVxWW7NiP8B2ik4g4iZJgnlSg
         XsF/VSVJcH5CX3JDAFWjkGBTc4kRhT2hJSWLtmEy3DDYj09Rw9reifhXM+El7+x8uoF5
         Mn0lS65tJPR/88cJseMzenOqkus+6IF/MVK9q+jP7mdvuqpos+WyWjvszlRfyD0VszVp
         y19w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826120; x=1797430920;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z5c4i2v3s9lhhltc1sdd+ZIihWwt0ERJm8ZvXghk/7w=;
        b=bdn3J999iWstQaADb5uCq+axZbcjnVPbIAxn04l3DatqWU1FpgECvVBUH59dhfUt1c
         dmiTbEXgZGM2yVfQaJvoIp0nmHQkud4c+X/27cAzwgpiUecpUTtjV/nGjA/EfMmvTBmF
         hpuAnoxuuyDgONPAC/O99+HYyWdTI31fRyKGuk/BUjonZXAjeDn1mskl69S5DO5y32jx
         AbxU9P7+Zp76ytOkaq1IapWc0ZUSaOKVscl+dwv1RfrIn/aunEim/iytmSmZJp43NOol
         I4ZdSWPR6X+GOFr/TheVCv940h5H0FJiRPjkwr+ed6nLzPpKrC2qgqyoxC/MdUVLSdEw
         gGSA==
X-Forwarded-Encrypted: i=1; AL+hErFA9qChgStbq8rKJQHesLSq1WAzU4e0ptiYJocvaQ/L3Po6eJ6C6ag4Y26DhHeVX4ICfFGw1AhuR7VJzNA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtuu1RjImfArNAoGh1nw6ssUJbJyw/axs3G2AkYBbVO0vpqZsQ
	qgEdK+i36cO52PWEpphDmKWqL4YtsmCjE2Ndbq+h50FD/qgw4mR8o5XG/3+ulqdNkzqU6BSyeoX
	sy9qfqbayw81+0WDVjONwAmva3CEXro8rbMdTJfu0ZQxb9KEfH/X6W9XKxTKVKYKAisA=
X-Gm-Gg: AZFdTZfPPvRTYN3T/EWtdCRIge5ccuHgrESdXC2u/mJ1U7WqIywwS5u49FRxXPG6YI6
	a5/dPjvnHIUCVBhcCzprnkY0GOBltR+m7G/tpybWUCyzTF29PP6J7aV6G8QT7j7Ubb2NaSEXYSQ
	IB0MOzyvYqBsTWxu0WjqNlzE1Xrjsd5CHxuF5O5g4W/k9ToDMEw92sLldr3qxzthcdipTqQoUMX
	D30qbW/p6qSAprLMHSXECm1jh4mQ0Yf0qRjknn1H1guzCsXPGJOxDELNnMalJzuoSCqxPkhiEzG
	vjDpDcU5YQ6bRunMnVauEiTuX6SqgmmWJkLVenkYTOany3tToMsld5HS33AI8YQttFj21Z5WfLZ
	7Nb+ZRSpUDsyUYOUVr1aKWgnuAV4wUlL4l5DLcVt5EraD01UTRr3d5d1zXma/nTGpnhEllDjyNQ
	5LY9t4mw==
X-Received: by 2002:a17:902:e54c:b0:2f1:2d37:6e93 with SMTP id d9443c01a7336-2f42c587082mr33977955ad.45.1796826119743;
        Wed, 09 Dec 2026 06:21:59 -0800 (PST)
X-Received: by 2002:a17:902:e54c:b0:2f1:2d37:6e93 with SMTP id d9443c01a7336-2f42c587082mr33977535ad.45.1796826119136;
        Wed, 09 Dec 2026 06:21:59 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.21.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:21:58 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 0/7] usb: dwc3: qcom: Add firmware-managed resource support for SA8255P
Date: Wed,  9 Dec 2026 19:51:45 +0530
Message-Id: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b196409 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=KySitE5FWxHOadyUSu4A:9
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX2/9sdDdppyrY
 L95eejSYUfUjHS/6lBWNrnC32a2AQyO1AEP5nHtwWjOe5dxpP2z+R6vT4KTjCxEtlksWYZTWBq5
 PsoWC6A0WbOTt9ru00BxUBrbx43BdIiHfKX+4G/6GMftjTqulHM+6hwkCW/gJPgFQoWSkkrQo46
 0gY/O7ikfR6zOrAqIH2KuJswgeATtkfD2eb7g1v9Bt73ewNQrm5Bl5oe2ByNIVYlZNb0znZcD/k
 QAMjsoc2wTIrHMHlVZjqq+8h/CCErMZKYTap+fDXVMXMTz5DCtmlxoeUnGPvuim80DUrSGw8qwM
 pW+n0Fb9Gsp4Z9L6AFW031d+Z8UC+TkAryMTUp1/gO6s1bLMNA4yajHKsljQ9sD9J543XOMrKeq
 /cQUFazga+HtfGGUzZWmUD5QGvqb0Du+ksLNX5sCeAufles7VGywq1s5bGtDOAxO7WCPlAP8aNy
 hMSPjVkGUzHhKUtzwPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX+8LtLQ8JTULs
 MA9xWDiLlZAHhuofmOna963pYpRA9UuzxyCN7WIRZP8Hwu3ksfp1mPhP9ReCLraWHEwVWt73WlD
 bQafgtj/GDJHd0eqFcB+snx1d3lRQGk=
X-Proofpoint-ORIG-GUID: zK9OIyKBdPSQGdf9zNuXtz02kZXY3C_F
X-Proofpoint-GUID: zK9OIyKBdPSQGdf9zNuXtz02kZXY3C_F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090054

On Qualcomm automotive SoCs such as SA8255P, the USB controller runs in
a Linux VM while the platform resources that the controller depends on
(clocks, interconnects, resets, regulators and the GDSC) are owned and
sequenced by firmware running in a separate VM:

    +----------------+          SCMI          +------------------+
    |    Linux VM    |  <------------------>  |    Firmware VM   |
    |                |                        |                  |
    | dwc3-qcom.c    |                        | clocks           |
    |  "power" PD    |----------------------->| interconnects    |
    |  "bus"   PD    |----------------------->| resets           |
    |                |                        | regulators/GDSC  |
    +----------------+                        +------------------+

Linux has no direct access to these resources; it can only vote for
two abstracted power domains exposed over the SCMI power-domain
protocol:

  - "power": gates the power supply (GDSC) to the USB controller
  - "bus":   gates the clocks and interconnects used for data transfer

Register accesses through the controller require "power" to be voted
on; "bus" additionally requires "power". The vote policy implemented
in this series is:

  - Enable order: power, then bus
  - Disable order: bus, then power
  - Runtime suspend/resume vote only "bus" -- "power" stays on so that
    accesses that can legitimately happen while runtime suspended
    keep working.
  - System suspend/resume vote both domains.

The two domains are attached with PD_FLAG_NO_DEV_LINK because runtime
suspend and system suspend require different supplier states for the
same consumer, which a plain device-link cannot express; the driver
manages the runtime PM references for each attached domain explicitly
instead.

SA8255P also needs platform-specific handling on top of this. Automotive
platform requirements call for powering down the controller's GDSC and
entering VDDmin on the APPS side during system suspend, so the
controller loses all of its state, including the Qscratch programming,
regardless of whether wakeup is enabled. Runtime suspend does not remove
power. System resume therefore has to:

  - reset the controller and have dwc3 core reinitialize it
    (needs_full_reinit),
  - reset the xHC, which dwc3 now requests from xhci-plat whenever it
    powers the core off for system suspend, and
  - restore the VBUS override when the controller is not in host mode.

This series applies on top of usb-testing. It relies on "usb: dwc3: tell
xHCI that it lost its state when the core is powered off" and "usb: dwc3:
qcom: Add support to skip phy management by USB core", both of which are
already applied there.

The PIPE_UTMI_CLK_SEL restore that earlier versions carried is dropped
in favour of "usb: dwc3: qcom: Restore UTMI PIPE clock on resume" [2]
from Filippo Falezza, which is still under review. That restore has to
run after the controller reset added in patch 3, as the reset returns
Qscratch to its defaults.

Patch overview:

  Patch 1: Track whether the wakeup interrupts are armed so enable and
           disable stay balanced across runtime and system PM, and
           stay disarmed if resume fails.
  Patch 2: New devicetree binding, qcom,sa8255p-dwc3.yaml, requiring
           "power"/"bus" power-domains and the USB PHYs for
           firmware-managed platforms.
  Patch 3: Recover the controller after power loss in system suspend:
           reset it on system resume, set needs_full_reinit so dwc3
           core powers the core off and reinitializes it, and skip
           direct_complete so the resume callback always runs. Replaces
           broken_suspend with power_lost_in_suspend.
  Patch 4: Restore the VBUS override after system resume.
  Patch 5: Assert the controller reset on remove and probe failure.
  Patch 6: Firmware-managed "power"/"bus" domain voting for SA8255P,
           wired into probe/remove/suspend/resume, with the probe
           error paths and the system-suspend-after-runtime-suspend
           case keeping the votes balanced.
  Patch 7: Enable the VBUS override at probe when the default role is
           peripheral.

Testing:

  Tested on SA8255P Ride with usb_0 (a600000) in peripheral mode and
  usb_1 (a800000) in host mode, using a linux-next based tree that
  carries the SA8255P board support, with the patches of this series
  and their dependencies applied. System suspend was run with
  pm_test=platform, so the SoC did not lose power; the firmware-managed
  domains were cycled through SCMI as usual.
  - Wakeup enabled on usb_1 (host), power_lost_in_suspend = true as
    posted: 5 suspend/resume cycles; "HC state lost" was reported on
    every resume (5 of 5, none intact), with no xHC errors, SMMU faults
    or device disconnects, and the wakeup interrupt fired.

  Not tested: recovery after a real power loss (VDDmin), a real wakeup
  event from system suspend, and the failed-resume path of patch 1.

Changes in v6:
  - Rebased on usb-testing. v5 patches 1 and 2 are already applied
    there, as are Krishna's skip-phy patch and Joonhoe Kim's "usb: dwc3:
    tell xHCI that it lost its state when the core is powered off", so
    none of them are part of this series any more.
  - Dropped "usb: host: xhci-plat: Support XHCI_RESET_ON_RESUME via
    device property" and "usb: dwc3: Support resetting the xHCI host on
    system resume". dwc3 now tells xhci-plat that power was lost
    whenever it powers the core off for system suspend, which is what
    needs_full_reinit causes here, so xhci_resume() resets the
    controller without the static quirk. The quirk also blocked runtime
    suspend while a device was attached, which is not needed as runtime
    suspend keeps power on this platform. [Peter]
  - Patch 3: no longer sets xhci_reset_on_resume; commit message
    updated accordingly.
  - Added Reviewed-by from Peter to patches 1, 4, 5, 6 and 7, and from
    Krishna to patches 1, 4 and 7. Patch 3 changed and carries no tags.
  - Link to v5: https://lore.kernel.org/all/20261123104727.1539149-1-faisal.hassan@oss.qualcomm.com/

Changes in v5:
  - Patch 1: moved to the start of the series; carries Acked-by from
    Thinh and Reviewed-by from Krishna.
  - Patch 2: new; disarm the wakeup interrupts in system suspend when
    the device is not wakeup capable. [Peter]
  - Patch 3: now follows patches 1 and 2. [Peter]
  - Patch 4: no change; added Reviewed-by from Krzysztof.
  - Patch 5: no change; added Reviewed-by from Peter.
  - Patches 6-8: the v4 broken-suspend patch is split into the dwc3
    xHCI-reset plumbing, the power-loss recovery (broken_suspend is
    renamed power_lost_in_suspend, and the PIPE_UTMI_CLK_SEL restore is
    dropped, see above) and the VBUS override restore. [Peter]
  - Patch 9: new. The controller reset on remove and probe failure was
    part of the firmware-managed patch and now applies to all
    platforms. [Peter]
  - Patch 10: attach the domains with devm_pm_domain_attach_list(), hide
    the firmware-managed handling behind the resource enable/disable
    helpers, return early from dwc3_qcom_interconnect_init(), and index
    the domains with an enum. [Peter]
  - Patch 11: program the VBUS override once, after the initial role
    has been determined, instead of from the role-specific branches.
    [Peter]
  - Link to v4: https://lore.kernel.org/all/cover.1793212717.git.faisal.hassan@oss.qualcomm.com/

Changes in v4:
  - Patch 3: addressed Krzysztof's review of the binding. [Krzysztof]
    - Fixed the interrupts to exactly six, with the names listed in the
      schema, instead of a variable count.
    - Fixed phys to two entries, named usb2-phy and usb3-phy, and made
      phys and phy-names required.
    - Dropped the redundant minItems from power-domains and the
      explicit "clocks/interconnects: false" properties.
    - Kept "bus" as the second power domain name. Unlike the "perf"
      domains used by other sa8255 bindings, which are SCMI performance
      protocol domains with OPP levels, it is a plain SCMI power domain
      that is only switched on and off. Noted this in the description.
  - Updated the patch 3 commit message to match the binding. Rebased on
    the latest usb-next; no other changes.
  - Link to v3: https://lore.kernel.org/all/20261010053246.2991984-1-faisal.hassan@oss.qualcomm.com/

Changes in v3:
  - Dropped the software node used to pass xhci-reset-on-resume from
    dwc3-qcom to the dwc3 core, together with its probe/remove
    handling. The flag is now a field in struct dwc3_properties
    (xhci_reset_on_resume), set through the glue driver's probe data
    and forwarded to xhci-plat by dwc3 host.c. This avoids the software
    node lifetime problems that led to the revert of the earlier
    approach. The old patch 5 is merged into the broken-suspend patch.
    [Thinh]
  - Renamed the flag to xhci_reset_on_resume and placed it with the
    other quirk bits in struct dwc3. [Thinh]
  - Depend on Krishna's skip-phy patch [1]; the property array in dwc3
    host.c now has 9 slots (8 properties plus the terminator) to cover
    all quirks that can be set together.
  - Patch 1: changed approach. Instead of re-enabling the wakeup
    interrupts when resume fails, track whether they are armed
    (wakeup_irqs_armed) so enable/disable are idempotent, and always
    disarm them on resume, not only for host mode with wakeup enabled.
    On a failed resume they stay disarmed, since a level-triggered
    wakeup line could otherwise keep firing.
  - Patch 2: dropped the wakeup value derived from the PM message in
    the resume path, as patch 1 now disarms the interrupts
    unconditionally.
  - Patch 3: interrupts were minItems 1/maxItems 6 and are now
    minItems 5 with the names listed in the schema; added dma-coherent;
    dropped the free-form descriptions of power-domains,
    power-domain-names and resets.
  - Patch 5: also set needs_full_reinit so dwc3 core re-initializes the
    controller on system resume even in host mode with wakeup enabled;
    restore Qscratch (PIPE_UTMI_CLK_SEL, VBUS_VALID) on every system
    resume rather than depending on wakeup, only forcing VBUS_VALID
    outside host mode, and never on runtime resume; skip
    dwc3_pm_prepare() so the resume callback always runs.
  - Patch 6: dwc3_qcom_domains_put() no longer returns an error: the
    runtime PM usage count is dropped even when put_sync() fails, so
    failures are only warned about and cannot unbalance the next vote.
    System suspend of a runtime-suspended device now also drops the
    "power" vote that runtime suspend keeps, so system resume stays
    balanced. Probe error paths now assert the reset again. The
    remove path is simplified accordingly.
  - Patch 7: new.
  - Link to v2: https://lore.kernel.org/all/20260903153827.3463313-1-faisal.hassan@oss.qualcomm.com/

Changes in v2:
  - Reworked the resource model from OPP-based performance-state
    voting to plain power-domain ON/OFF voting via "power" and "bus"
    domains, addressing Bjorn's objection that OPP levels conflate
    performance-state selection with power-state signaling. [Bjorn]
  - Documented the PD_FLAG_NO_DEV_LINK rationale (asymmetric runtime
    suspend vs system suspend supplier state) in the firmware-managed
    patch.
  - Validate the number of attached domains against what was
    requested instead of assuming attach always returns exactly two.
  - Fixed an unwind bug where a "bus" domain enable failure during
    probe would return without dropping the "power" domain vote.
  - Added the new qcom,sa8255p-dwc3.yaml binding.
  - Terminated the broken-suspend software node's property array and
    fixed a bug where the software-property walk in dwc3 core did not
    continue past the first match.
  - Fixed dwc3_qcom_resume()'s broken-suspend reset to only fire on
    system resume, not runtime resume.
  - Link to v1: https://lore.kernel.org/r/20251127-controller_scmi_upstream-v1-0-38bcca513c28@oss.qualcomm.com

[1] https://lore.kernel.org/all/20260914-xhci-skip-phy-init-v1-1-9c46b31a5a39@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/

Faisal Hassan (7):
  usb: dwc3: qcom: Keep wakeup IRQ enable/disable balanced on failed
    resume
  dt-bindings: usb: Add qcom,sa8255p-dwc3 for firmware-managed resources
  usb: dwc3: qcom: Recover controller state after power loss in system
    suspend
  usb: dwc3: qcom: Restore VBUS override after system resume
  usb: dwc3: qcom: Assert controller reset on remove and probe failure
  usb: dwc3: qcom: Support firmware-managed resource states for power
    management
  usb: dwc3: qcom: Enable VBUS override at probe for default peripheral
    role

 .../bindings/usb/qcom,sa8255p-dwc3.yaml       | 114 +++++++
 drivers/usb/dwc3/dwc3-qcom.c                  | 319 ++++++++++++++++--
 2 files changed, 411 insertions(+), 22 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml

-- 
2.34.1

