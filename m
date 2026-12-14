Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228568;
	b=OI6naVyRf2xMhOWT38XsGomV9ekwh09vs4Q/gymT+14/ChlYPaKDS2sfvYZogvP9DTC4
	 iA3qjC3iQFCu05ycsjNYAOfw+02b62cv8LuLB+qM8iLAGB1vJqUFZ8P3/hvXsY10D7esS
	 SrUHDEONBMIxQnq5PmXDk7yw1VNGlzE2Sadtig4wxeFqJ3BRbq0HyAzVuqUz/OFoZi+KU
	 s9W3ejjLNE2uaA7R9aBpkEfgpY9i90s71yQllMhmV4v1wfuajAOLyaIi1PVow4z66tAJl
	 IY93OwXEzPSewpqpLPj2sHd6NRxiPdMFmpWeULnIjlWH2sjSY07Nx6fRujWISALVCBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228568;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+hse/7vKdqazkpShL6P3Ib+yeIpFSlzkDlKBXXRYfDw=;
	b=Ysh/SpOV3aTufU5JYJGTtH+Sf5vU+la+azU7DY5fLwnpkmjYsWmT75qTnAG7QZViiN0A
	 LsiL5o2VI5nkhLfi/jxZCzcxkBZGgG6O/s5BqfOXtt0JDvPADKQY1Jke3sFXW6TR+Za4r
	 8l/olOiaBrCHw0Uduaxc28bTYE3AJE2RwRzYAIs8G2NRVGOVLK1qFtLTuWSd9SLXJiq+y
	 fyzxCIdLcCoCgoxnBmgbv11fve/HFPu3i8rFlSQrHVKj7kzNU2uEh4ZSVQ7XN41lrfkea
	 FTj4h37l4RwKkFcCueDeo0dIS3SQcUweUy2TgBR7ICbNHHR2jrAU5jy1ExgS60d1Oww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jxl5nE6V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aJc7GgYO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528C1606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 528C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jxl5nE6V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aJc7GgYO
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f0BE942450
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:09:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=+hse/7vKdqazkpShL6P3Ib
	+yeIpFSlzkDlKBXXRYfDw=; b=Jxl5nE6V4Uvea8/DUxAbiJ9QZvNayUBWTSSvud
	pVz+gyrpd+UdC3KN4PRNyPatJaHngeqcHwuXVKHPYX+GGS1SN0Wu5Tv3Vft3WQec
	svZCfzPYLTGY4NWsGswKGP7l3rp8028W6Ud0zu118noUH5xSTYBRZ2xAhveDwlN0
	gabrsqG5mvA//GtGjMPJOadJTqLd1iOKIgb5wNe5G2ZjaQHDt7a7HyJ2w4gN39FQ
	TzczcICS3bNPuCZtZZWmpsBQSr1GbqtYHuAKscMGszp/wbjIRwsRlrqo+3xb2isE
	VCEkda302dWnuaI5T5Ni7mUlqwDWV8lsv7JcBQ4AcekpuDvA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfhcmtb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:09:26 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so4174262a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797228566; x=1797833366; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+hse/7vKdqazkpShL6P3Ib+yeIpFSlzkDlKBXXRYfDw=;
        b=aJc7GgYOhWUyEfI/wfNgtA2gv6iuLG5P9KO5hcy8heWRxfOYEzC8Fq7YfTZzgrDWxG
         QLA/PSW1xhosntkBtZ1YwgHvOTONYCS2X5lFlLv8yRJ9j7P3VwBX5J/0cQuLrblfs9Mr
         ABtpJ5bJaHtpEOnN0BFNIyqDH1SugZ6gRncE4F2jGo+3mGbI7mJSWAq4D37eLpy/Mxkh
         Mg3vGtYiAiglaRAoYfhJJEn5uK+bV2R6A/bSxqpflJ6VPBaq31BPTPy4QBAQGuRzszWW
         wxnqRrKUdWd0o+PLPzgPof7m85Pi6toeo70ybv5udOPJMy0VWWGGz9i1+MzwBuKN+YUl
         fW4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228566; x=1797833366;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+hse/7vKdqazkpShL6P3Ib+yeIpFSlzkDlKBXXRYfDw=;
        b=lBgZS8L1pAsiXR8ZFS+cOq6l5An1fhSYI2fU6SSNamvdN8JhZ+dCuf5VNzJn3e26vx
         N8enVztNSH1GRNJH7lDMZ+xIKLG2nUNYKTMEi3hH1ZZKLZ93naIu3dopFAgC/m9avo1o
         chRImYqHcW+QdN8f5Pu2U2Snz6wqD2imkIQ+GvaEPnPJVneXZeUImeUGbwrIhBwyu41r
         RNLrhz1Gg79j6Pv4TCuiv0R0INBFoNx5HSdQFnglLGPjqGx1KeQDGUadeWHeY1MV0v85
         DIV9fUlzzBy2S6jzOqHVmbotpxqCUU26srp6ALP2QbGKOwOp1h+ZY60X5Vlo2Q2IOgKh
         iH9g==
X-Forwarded-Encrypted: i=1; AL+hErG29Y2IkZXajVrT+hItqRgQxOidjIReLVs3l245LpWFsTmZRHMFfiW+uGcTuL8In7MEa3yQ2dF3W0A2umc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy102pGBAfShVZCz+CY+YNrdAH9urWOxKvZdd4lQb+EO68F98t
	YY5mvfWldvDsgJ2m8UVw+j1NiVByqIBpCekzFZY7Qt8e+LozlIEt8HZAHLErpRxUQBfMiOMVWWG
	jcxEqb74wf21rXUg24YeejeVTYrW2Oxjwa/gOhlLTYhfeh0fX2r0q3YSb6kHPQXHyjZQ=
X-Gm-Gg: AZFdTZegi5QZSKQhQSRiqJyStiEvEQUlVqmrlrVI7xVcpL+VqqHbMYFBb1rEG+1rPt1
	HT+uxKfCLCT9ScjIC479KfctEKyC98/WwPbAvkjE1nd2RDxHqgiG2xi0MXhhnsU8GqNx82Bs5cc
	Jq9+9d4OJmPUhCZZtdK0bWx9ZoJOkDPvIRszXEWVg7Vv5Nf+0IuLMgerBnHsbYDZFyaIYgbspsX
	xEi4Xs/fchKsHu7xwEAe8lyhuoq8r1QenaEmGF1inwvgaSzdiKasxijE25eN6a32o228sRMAW5C
	6DO9p9oKlmpYexGEtbtlUU2Q5wSkkOs9fFKOxhrfRNrEmLVYlpeq77tTIzN+9pv8JBjr/GRB4PK
	Vu6yXvYFbSmK+o7hiDUSKx0/r0znOxfVXM+wOI8qDtgXyOPMaQATQWA4Cue7OeGhiEo02c/02k4
	B/okeF2vwZ
X-Received: by 2002:a17:90a:c2c7:b0:3ac:9c37:9426 with SMTP id 98e67ed59e1d1-3b8e9ff4703mr3915758a91.31.1797228565948;
        Sun, 13 Dec 2026 22:09:25 -0800 (PST)
X-Received: by 2002:a17:90a:c2c7:b0:3ac:9c37:9426 with SMTP id 98e67ed59e1d1-3b8e9ff4703mr3915742a91.31.1797228565494;
        Sun, 13 Dec 2026 22:09:25 -0800 (PST)
Received: from hu-parihar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b73asm31829445ad.15.2026.12.13.22.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:09:24 -0800 (PST)
From: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
Subject: [PATCH 0/3] misc: fastrpc: enable SMMU context bank pooling on the
 CDSP
Date: Mon, 14 Dec 2026 11:39:07 +0530
Message-Id: <20261214-sid-pooling-development-v1-0-e2d93fe7640f@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAASIH2sC/0WNTQ6DIBgFr0JYl0R+iparNC4QPyyNgAU0TYx3r
 9UmXU7y3syKMyQHGSu04gSLyy6GHegFYfPQYQDi+p0xq5ikjHKSXU+mGEcXBtLDAmOcPIRCblz
 ym9BUM8nw/p4SWPc+zPf25Dx3TzDlq/stErzmPVnO2b+o0NGjrCZe5wKJcCvEVfCmkdSq5Sh0O
 gMx0XtXFKqMtnXDraXc4nbbPjgIxZnZAAAA
X-Change-ID: 20261213-sid-pooling-development-936394a1a262
To: linux-arm-msm@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, quic_chennak@quicinc.com,
        dri-devel@lists.freedesktop.org, Arnd Bergmann <arnd@arndb.de>,
        Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX0lhdHo7X7Wph
 D1vM/XLZ5/Bfxwo/q3/aip4PzNCDRPAEmhZmAt/2i4d5FOgTU++zFRZlbTsLysQrEPbU8mRgk7M
 YpxTVG1Xsz+FanA+1InVuBJ9iXGAnES3duHz367fZFjJSlzZzM5GXKXlc/0zWqw0B+Lvm6/bvj8
 1zRSG/76fLj8eMMnlVnhpTW0wxxYflDQL+UxcDmYH4g6OQKcmun+AKpNLDCHPzL3uByglKF95+z
 kA0MZgnimloLMzHWgjZezkrHvYEx7ovW+ALkn7HuWRrouLFGPCmNv5cLSr+a0buc/Q05kVwFx1S
 zw+uOQWiDnkw8ETzm7dIXiWa6IoKLfwrsyzy66uJAz/qwzQ3DMfo74bXiYI/1cTAIxUPELAmlFR
 SF7eFfMA4HUHB+UClDlDb0d50buaU1hSsGya/4U3Hr2Ph+ANn6EvvMNVn/dobczwiAZ6cnKdTdI
 cJMEfLv6OS2eZobM7OA==
X-Proofpoint-GUID: W7KNn6E1ao9nyptVZvyU8aWlUwOHef7M
X-Proofpoint-ORIG-GUID: W7KNn6E1ao9nyptVZvyU8aWlUwOHef7M
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1f8817 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=t0n6yPDzU1ZafJl3NcgA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX7Fg8RVxEcrHP
 VoioIO6OosqxMCpcfYwMpjPxlWQeFfkGbLNqRlgephFEy5V9KvEQMMYgSikbOs7aIWVm71dAAtF
 mi9oO0Mw4/FXK1GjASb5O54ZRDqzsus=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140024

Today every FastRPC process on a channel gets one dedicated SMMU context
bank (CB) for its whole life, and a single process cannot map more than
one CB's address space. On the CDSP, the number of CBs is small enough
that a handful of unsigned-PD clients can exhaust them: open() then
fails with -EBUSY for anyone else, even though most of those clients
never need a CB of their own.

This series lets a channel share a pool of CBs across unsigned PDs
instead of giving each one a dedicated CB, when the firmware supports
it. Nothing changes unless the CDSP reports the security attribute the
pooled path depends on, so channels without that firmware keep today's
one-CB-per-process behaviour.

 1. allocate the session at attach and create, not at open:
    moves session (and client_id) allocation from open() to the INIT
    ioctls (attach/create), where the type of PD is actually known.
    This alone changes no observable behaviour; it just prepares for a
    session that depends on the PD type.

 2. add the pooled session:
    introduces the pooled session itself and the per-CB role (dedicated
    vs. pooled), and routes unsigned-PD attach/create through it when
    active. No CB is marked pooled yet, so this is also a no-op by
    itself.

 3. enable SID pooling on the CDSP:
    turns pooling on for the CDSP, once per channel at probe time, when
    the DSP reports ROOTPD_RPC_HEAP_SUPPORT and enough CBs are free
    after the reserved ones. Three CBs stay reserved for the root PD and
    signed PDs; the rest are pooled for unsigned PDs.

All three patches depend on the probe-time DSP capability query introduced 
by Anandu's "query the dsp capabilities during probe time" /
"expose unsigned PD node for compute-capable ADSP" series:
Link: https://lore.kernel.org/all/20261212-master-v2-0-b839181438ec@oss.qualcomm.com/

Signed-off-by: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
---
Abhinav Parihar (3):
      misc: fastrpc: allocate the session at attach and create, not at open
      misc: fastrpc: add the pooled session
      misc: fastrpc: enable SID pooling on the CDSP

 drivers/misc/fastrpc.c | 791 ++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 686 insertions(+), 105 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261213-sid-pooling-development-936394a1a262
prerequisite-change-id: 20261127-master-3f445438861f:v2
prerequisite-patch-id: cc1d24d7b319b14e497ecaab1578873409dc3e4a
prerequisite-patch-id: 863a410e72e11194f3f3fb0d739d686fd90a0466

Best regards,
--  
Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>

