Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496650;
	b=DPAasQHj2HcKbn8cbFpBYQyFFSmbbZc/17UMUg3T/+yq4v65Wzcx8x1xWqncn4CYPwVX
	 tlY3EaR5QTdS7jS+wARJFko6xFK7xEiy42DAvilpg1WYjBsvhRygzCs2AJPn5geplgKt4
	 lni0GDjQT6MqQrmLB4on1xai431Z93m+PxRKWIUb92YyLMQ+F64UO91sE+FYSlVQUNbgC
	 RtXcOR9dQIFjmlnZBJz9bsHk6LqiwGel0fh1WyzXqKABnZj5s58vhNWQS+bOIfnCPc814
	 /+grkvKa6qD1go3P4T2Wyqk0BF5XhBbl18oVqKtTAQP7P1sEG7yhq6vvCjw0CHH658g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496650;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CLcwPTJAojxYqLWkErG/DoXSzs843dmh8y2w9DkILc0=;
	b=zfcmiLaNR0FzdRh/gUG+35aaKNo004S7e2pTKamfRkYv3+PaAFfIDKdZTxZMalnH0bF0
	 +fwEJZtHHNtLfw7x191G0UhLIi/NLGmlIii2y9rOuHb8mEZrUA8sW7tci3ovb+/gJeWka
	 VpZbJ8J1HXuKxij2E9M9euQGa/pMjCTEHZ05b/4wcr4e7OjHgArA2AHmP0pqWCjPGHAiM
	 KV+gDbsVF16YnPY07m4T1ZxKNkccH81j9+mMBsJ8bBRyHpT8n5Rg7W5PYTfzeMrZ+T4V5
	 /A+nxNNAuoZuO7hPZ9pVs3dRW8l/7+HD8Y/KpRzlhQU7Uaq7aAzz/NtlN21rU0r7ZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WqeG6hWo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QRIb5MEb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2526606A685
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 18:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2526606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WqeG6hWo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QRIb5MEb
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GmHaZ513420
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 18:50:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CLcwPTJAojxYqLWkErG/Do
	XSzs843dmh8y2w9DkILc0=; b=WqeG6hWoEbAO7vkoGCZEL8fOdCDgy+j+DtPmR6
	KPx35I9NlMLlZppLafAJAACuZQez1cCZTYtxbJeOhth28tp3QgsC6hrzpjaZI3l4
	GLYL3Yq+U9GwZbb4986++9xRmVhEVJLoulFUX6kIau7OaaIyRg7juhIFaNsuhsAR
	1xPh7z2EqjZjRL88gm0OQRctmvvOd+8Yn516uNUnifatz2ojr8FA/PdtOe/75m2F
	yKD9EY5kKzuVl4MIZy9i12jfwSBIO7mFYwU4KhXQumHwffnRCUvhV72PMuhfkggR
	1LsTWqg0nXQ37+Bux/E1HmefViHj75jwFdkV+96Mm+yp0U+g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshhsqa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:50:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53661e036a2so33574821cf.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 10:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796496648; x=1797101448; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CLcwPTJAojxYqLWkErG/DoXSzs843dmh8y2w9DkILc0=;
        b=QRIb5MEb3n74aJUuR94w1+NkweomwsgiI8aRYKhW2yyMP2SIpBHx4vI7lknN/3HbDV
         22jAvG5G/Wb7+/EQgSwwjFtnY68zYgI2HA2IXm65Y0kMH5o5avTcyMhgS004QP8OS9mS
         P+7iNF0fRHUG7T1Hs5kCYM3+8poS3uv0fBIUYIzzVJVWvww/lSTZWc43kmQnP/i0ybBs
         9kEZwjifxPILr4IrubPACfmifh9kxz8HmfrDtn94Si3T3p8o7l/AIKF8z627ylpRrzu1
         JFPqu/daUn+nr9Tja05mxZSo45uPAL58oh9TYoxsh6G35flHMPPopFETjrNeGXI4N/oa
         jOzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796496648; x=1797101448;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CLcwPTJAojxYqLWkErG/DoXSzs843dmh8y2w9DkILc0=;
        b=B9qLBC8Zd9g42sJkZggPSzT+VTwKuZZkkg6ddRoj78yU6gUwJ/Hkkhc2rFtFTX2MMq
         2Pto26S/egIk/I7XttvOUtLkO4Qw2QUiLmssr+swV1K4MySwFQagsPGRCtZCxtzwvlPR
         smcmGWKBKo8feM4yV8wb9VzP7l3Qpp32E0NpPmHfEFfi4K9LnuD+ql0/i4SUfHAFjfyQ
         vNGIE6VzwpIfmU9RV0TqMJ/h4bXDLH2ySsu3RNiWPX4bKYK7JygwjfOOdNvj/lrFesJw
         g9w7Dec2Ql1kFIu/DwwTe0WeQOKh3wbdyox6TxuCDdGK6byzJiSxliwopRrNO1Z9XTcV
         et3A==
X-Forwarded-Encrypted: i=1; AL+hErFlArJfZsy6oAcWtlx78Ru/stISNiHpfyS1Iyw+0UpDl4f2OTgUOK3TEAmQuxW2RbTeCYT557zrAmWU+Fo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8P9arIvlcWGwAp240NGL13AtaI0Hey/TCd2tQrRCvKuH2/C9eX
	2VF8ZyBjf5fB2OG3wufkKu8cB4lJeU7W6YA4V6XcC+EgqlJHm2m8iGd9txcHm88CKoCFNmBEDbp
	bRkoL2WW9np2mR+VYEhWhMBwRJZpj5oCnflCqKeo2Wn7DfUmVFdgBJ9mpkkEgyHuO8fA=
X-Gm-Gg: AZFdTZdxGekiHg7JfyNXvt+GFCrf28aijWvrh7noaEqeC/bQzfR7xDufGu7n0JrMFy8
	Iy62v10rgiauY8ihbfG9G7yfIjy1BFvcQkplEU7AQZiOS3JlaKHDDSTaAmx0jnF6IZTPFvL6TwY
	Eq3pz+sHAC1YyOKvew/b+OJPtaim0E8b2IdZMH/AjiqkmcLV7UFb/CkntRcg3cWjMGQRu0qhsj+
	ckga9eyBd82fE6DwL/qm5PcjzlLKNAvZAylRVgfI4v8hS4+ILgknSWXkbNE3gGad9+kUGpOVZXX
	pMgISC1fCW+xeIwwqnxrlHAF2LuOzxgb5S5yBlqlUkGUWxWNN/Qxu7fgihL9HZJi6p71NFez9eu
	R2x83O3xy/j3OhXL4jBPgbMNM7MbMG2TFIBX7nu9qiCDE8xfGtXqntq3fDW7e4A==
X-Received: by 2002:a05:622a:2589:b0:536:3fa7:2c39 with SMTP id d75a77b69052e-55e3897435emr91763961cf.20.1796496647881;
        Sat, 05 Dec 2026 10:50:47 -0800 (PST)
X-Received: by 2002:a05:622a:2589:b0:536:3fa7:2c39 with SMTP id d75a77b69052e-55e3897435emr91763621cf.20.1796496647356;
        Sat, 05 Dec 2026 10:50:47 -0800 (PST)
Received: from localhost ([2a00:23c4:e5c9:901:c496:8838:86d0:bc8c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17c318bsm32622395e9.3.2026.12.05.10.50.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:50:46 -0800 (PST)
From: Christopher Obbard <chris.obbard@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 18:50:43 +0000
Subject: [PATCH RFC] efi/libstub: arm64: Disable pointer authentication on
 the ThinkPad X13s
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
Message-Id: <20261205-wip-obbardc-qcom-x13s-nopauth-v1-1-913a21a18286@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQrCMBBA4auUWTvQRGvQrdADuBUX+ZnYEUxi0
 mqh9O5GXb63+BYolJkKHJsFMr24cAw1xKYBO+hwI2RXG2Qr90K2Hb45YTRGZ2fxaeMDZ7EtGGL
 S0zig2imlvJOqO3ioRsrkef75Fzj3J7j+Z5nMnez4lWFdPw+pasyGAAAA
X-Change-ID: 20261205-wip-obbardc-qcom-x13s-nopauth-74777fd2759f
To: Ard Biesheuvel <ardb@kernel.org>,
        Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Johan Hovold <johan@kernel.org>,
        Marc Zyngier <maz@kernel.org>, linux-efi@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Christopher Obbard <chris.obbard@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8680;
 i=chris.obbard@oss.qualcomm.com; h=from:subject:message-id;
 bh=QpKcquGW+sAOMqLjOos7l8q+/Hw2Hh0jGL69qUjbfqM=;
 b=owEBbQKS/ZANAwAKAWNNxPBocEb4AcsmYgBrFF0FQ6y4fjEu53IP7X0s026iu8OgWKv0EFARU
 maezMQFtX+JAjMEAAEKAB0WIQTxi9yLbCX5CqI9UXRjTcTwaHBG+AUCaxRdBQAKCRBjTcTwaHBG
 +LQOD/98vMzqu2NjOR/GiAyJuDFPA16mZIDTX9P+VSFf2GllWt03d9mifNA3wYODP4VNBzY7wKt
 XlRD8+Fiw4oDaAltx0ObSKfFv78WmmXBMT7kLwq1GgwjDMtDehZPE1CtInTEwVvJobwVaYV51/v
 nycHByxpni6JNJX2IjTV7hYDDBvVIWX9dLs3gZsT593tzik1JlRvplD0Q6m501Z3UGFNZKnndFB
 NmjbGDNYiAsvLMNc9QGVPXrweSDXvxKXhHYBKPVadnQUzeMzlblGMnfs7Bsc9XXWBIqB7436cz2
 G4h+h8FodgTFUrrYi8jzvKZh33h2J9jIP8MokfYn6R+jCUJowSRvr083bMm4PqCidl+fFyd/2qL
 CmSkVGCz0Z5IrvvMpQDMgrZbNwwqj5Ey1c/nJdVnK0kxryE8X8S5cPsBLGtU/52xbNktitM945o
 TuH3ff3i+FxP3rPdqdelZJq7Hc3EOO1wgfb21wl98WeCRMUFL5b9Ii/iXIJSHyrbEot9qM5Gr6o
 xGo2rC35AeGgjE2gQz+wGPUFQcsGc75kNLycZvYKuths5XmqhV2qP440fDJ8kIh/vLqKzbMPYhP
 abBYc/YN+CpWRcf2bfn1vJpo4ufsT0G9WC1mQKAgjlQJbslGPW8QZA2CrRydFyw0ght1jcuJ+Qu
 wMpXsRhdnnH85Og==
X-Developer-Key: i=chris.obbard@oss.qualcomm.com; a=openpgp;
 fpr=F18BDC8B6C25F90AA23D5174634DC4F0687046F8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfXz1Pk5VoBcYuk
 YjcbbmxzCER7xlMCZxLKF+hzLu7WmT6T0yb8eIx+XWwePRA2EYx5T1wBd7ksSwdiQdXv/H+pGJn
 dIbpt4gdeEPv6yf8P9r20rSlpQB6oYk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfXzzAHC15DuNpx
 zceijAfOWxCvTJRwbOYBSo9CUquHxCJBqzKQM5i5GGKbfnBnL0MHB6YFWN+nYh2lwBk6gFiwT4i
 XKxyITyQcjRbMpiCHEfwlLrRgS7lS/HCzqjTuiegYAaWU7zhJAw8gA1O97GtHjDz4d5m94yuy8G
 2SKLylUbZiZu84hjzZsbCz0s5LjrKWyyNa5M9QYkOgl7DYHUGCGHn2xEW6+8wwHlkOn9n/qvUfy
 Na+pi9EcewPPycEsLWRjlAb/Nqzuox+9gVoMEODuc2yMtSWotAcA8zwJncsytjdBt91yHpYz3/r
 0wLpBW+w2n3nVPG395dkRfPoMh2UK2mb+pGr5J7p76ePWYauoDPMYq1WN8cFP4IeGAOKfAlU+py
 J1M2MYcyDUYNKxnsWngkS6x4TGM3qBRyG6ocY+fOTLcYmOHuzQqfOXwIm9cPZjDNgy7ShTx/OPp
 VvN7H74oOcKDSNzoghw==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b145d09 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=NEAV23lmAAAA:8
 a=danhDmx_AAAA:8 a=xNf9USuDAAAA:8 a=EUspDBNiAAAA:8 a=CuGLUm-1zsSOdMae9KQA:9
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: jLHKMPClgI7KVXfNoJrO8JzLtiJcS8Ah
X-Proofpoint-GUID: jLHKMPClgI7KVXfNoJrO8JzLtiJcS8Ah
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050075

The Lenovo ThinkPad X13s (sc8280xp) firmware appears not to let the
kernel use pointer authentication, and the kernel is not known to boot
if it tries. Today every user has to know to add arm64.nopauth to the
command line, and the X13s wiki, the Ubuntu X13s GRUB settings and the
Debian installation guide all tell them to. This is still the case with
BIOS 1.67 (N3HET95W) and 1.68 (update N3HUJ26W), the latest at the time
of writing.

  ARM Pointer authentication is not working (needs firmware fixes,
  disabled via kernel commandline).

The stub can already identify the machine from SMBIOS in
check_platform_features(), but has no way to pass an option on to the
kernel. Add efi_quirk_cmdline, which check_platform_features() can set,
and put it in front of the command line before the kernel is booted.
On arm64 the command line goes into /chosen/bootargs, which the early
idreg override code reads, so this works for options such as
arm64.nopauth that have to take effect before the kernel proper
starts. The options go first, because anything after "--" is passed
to init. If the new command line cannot be allocated, warn and boot
with the original one.

Set it to arm64.nopauth on the X13s, identified by a manufacturer of
"LENOVO" and a family of "ThinkPad X13s Gen 1" in the SMBIOS type 1
record, as reported by the 21BX, 21BY and 4810 machine types. Check
the record length before reading the family field, which older SMBIOS
versions do not have. Only do it when the kernel is built with pointer
authentication support, since the option does nothing otherwise.

Tested on an X13s (21BY, BIOS N3HET95W 1.67) booted from GRUB, without
arm64.nopauth in the GRUB entry. The stub added it, the kernel booted
with pointer authentication disabled ("forced to 0" for all six
ID_AA64ISAR1_EL1 and ID_AA64ISAR2_EL1 fields), and /proc/cmdline
started with "arm64.nopauth".

Link: https://github.com/jhovold/linux/wiki/X13s#kernel-command-line
Link: https://git.launchpad.net/~ubuntu-concept/ubuntu/+source/ubuntu-x13s-settings/tree/grub.d/ubuntu-x13s-settings.cfg?h=main
Link: https://wiki.debian.org/InstallingDebianOn/Thinkpad/X13s#Boot_Debian_Installer
Signed-off-by: Christopher Obbard <chris.obbard@oss.qualcomm.com>
---
The ThinkPad X13s does not boot unless arm64.nopauth is on the kernel
command line, because its firmware does not let the kernel use pointer
authentication. The latest BIOS version 1.68 still has the problem
every distribution and user guide for the machine tells users to add
the option by hand.

This RFC makes the EFI stub add the option itself on the X13s, found
from SMBIOS. It adds a small generic hook, efi_quirk_cmdline, that
check_platform_features() can set to put options in front of the
command line and uses it on arm64.

Johan carried an unconditional "hack: arm64: disable pointer
authentication" in his sc8280xp branches until v6.7 [1] and his X13s
wiki [2] still documents the command line option. This tries to do the
same thing in a form that only affects the X13s and that could go
upstream.

The issue has been reported to Lenovo. If a firmware update fixes it,
the workaround can be limited to older firmware versions.

Questions
---------

Is the stub the right place? Pointer authentication is decided by
the early idreg override code before the kernel proper runs, so a
normal arm64 erratum is too late. The early code could match the DT
root compatible instead, but the stub is the only place where SMBIOS
is available and SMBIOS also identifies the machine when it is
booted with a DT that is not the upstream one.

Is a generic efi_quirk_cmdline acceptable, or should this be arm64
only? The options go first, so that anything the user passes
overrides them and nothing ends up after "--".

I squashed the generic hook and the arm64 user into one patch, since
there is only one user. I can split them if that is preferred.

[1] https://github.com/jhovold/linux/commit/62f35e2f0a24af48216bb4853fe6ccbf0e8b51be
[2] https://github.com/jhovold/linux/wiki/X13s#kernel-command-line
---
 drivers/firmware/efi/libstub/arm64.c    | 25 +++++++++++++++++++++
 drivers/firmware/efi/libstub/efi-stub.c | 40 +++++++++++++++++++++++++++++++++
 drivers/firmware/efi/libstub/efistub.h  |  1 +
 3 files changed, 66 insertions(+)

diff --git a/drivers/firmware/efi/libstub/arm64.c b/drivers/firmware/efi/libstub/arm64.c
index c190a3ac97001..838df75a46587 100644
--- a/drivers/firmware/efi/libstub/arm64.c
+++ b/drivers/firmware/efi/libstub/arm64.c
@@ -55,6 +55,24 @@ static bool system_needs_vamap(void)
 	return false;
 }
 
+static bool system_is_thinkpad_x13s(void)
+{
+	const struct efi_smbios_type1_record *record;
+	const u8 *str;
+
+	record = (struct efi_smbios_type1_record *)efi_get_smbios_record(1);
+	if (!record || record->header.length <
+		       offsetofend(struct efi_smbios_type1_record, family))
+		return false;
+
+	str = efi_get_smbios_string(record, manufacturer);
+	if (!str || strcmp(str, "LENOVO"))
+		return false;
+
+	str = efi_get_smbios_string(record, family);
+	return str && !strcmp(str, "ThinkPad X13s Gen 1");
+}
+
 efi_status_t check_platform_features(void)
 {
 	u64 tg;
@@ -67,6 +85,13 @@ efi_status_t check_platform_features(void)
 	if (VA_BITS_MIN >= 48 && !system_needs_vamap())
 		efi_novamap = true;
 
+	/*
+	 * The Lenovo ThinkPad X13s firmware does not let the kernel use
+	 * pointer authentication, and the kernel does not boot if it tries.
+	 */
+	if (IS_ENABLED(CONFIG_ARM64_PTR_AUTH) && system_is_thinkpad_x13s())
+		efi_quirk_cmdline = "arm64.nopauth";
+
 	/* UEFI mandates support for 4 KB granularity, no need to check */
 	if (IS_ENABLED(CONFIG_ARM64_4K_PAGES))
 		return EFI_SUCCESS;
diff --git a/drivers/firmware/efi/libstub/efi-stub.c b/drivers/firmware/efi/libstub/efi-stub.c
index a824b2ba3026b..7747da185399f 100644
--- a/drivers/firmware/efi/libstub/efi-stub.c
+++ b/drivers/firmware/efi/libstub/efi-stub.c
@@ -62,6 +62,12 @@ alloc_primary_display(const struct efi_image_info *image_info)
 	return efistub_sysfb_display_info(image_info);
 }
 
+/*
+ * Options that check_platform_features() wants passed to the kernel, for
+ * machines that need them to boot.
+ */
+const char *efi_quirk_cmdline;
+
 void __weak free_primary_display(struct sysfb_display_info *dpy)
 { }
 
@@ -173,12 +179,34 @@ efi_status_t efi_handle_cmdline(efi_loaded_image_t *image, char **cmdline_ptr)
 	return EFI_SUCCESS;
 }
 
+/*
+ * Put efi_quirk_cmdline in front of the command line. It has to go first,
+ * because anything after "--" is passed to init.
+ */
+static char *efi_add_quirk_cmdline(char *cmdline)
+{
+	size_t quirk_len = strlen(efi_quirk_cmdline);
+	size_t len = strlen(cmdline);
+	char *new;
+
+	if (efi_bs_call(allocate_pool, EFI_LOADER_DATA, quirk_len + len + 2,
+			(void **)&new) != EFI_SUCCESS)
+		return NULL;
+
+	memcpy(new, efi_quirk_cmdline, quirk_len);
+	new[quirk_len] = ' ';
+	memcpy(new + quirk_len + 1, cmdline, len + 1);
+
+	return new;
+}
+
 efi_status_t efi_stub_common(efi_handle_t handle,
 			     efi_loaded_image_t *image,
 			     const struct efi_image_info *image_info,
 			     char *cmdline_ptr)
 {
 	unsigned long image_addr = efistub_kernel_base(image_info);
+	char *quirk_cmdline __free(efi_pool) = NULL;
 	struct sysfb_display_info *dpy;
 	efi_status_t status;
 
@@ -186,6 +214,18 @@ efi_status_t efi_stub_common(efi_handle_t handle,
 	if (status != EFI_SUCCESS)
 		return status;
 
+	if (efi_quirk_cmdline) {
+		quirk_cmdline = efi_add_quirk_cmdline(cmdline_ptr);
+		if (quirk_cmdline) {
+			efi_info("Adding \"%s\" to the command line\n",
+				 efi_quirk_cmdline);
+			cmdline_ptr = quirk_cmdline;
+		} else {
+			efi_warn("Failed to add \"%s\" to the command line\n",
+				 efi_quirk_cmdline);
+		}
+	}
+
 	dpy = setup_primary_display(image_info);
 
 	efi_retrieve_eventlog();
diff --git a/drivers/firmware/efi/libstub/efistub.h b/drivers/firmware/efi/libstub/efistub.h
index df3f88f4786b8..acc85ce8b94b5 100644
--- a/drivers/firmware/efi/libstub/efistub.h
+++ b/drivers/firmware/efi/libstub/efistub.h
@@ -44,6 +44,7 @@ extern bool efi_nokaslr;
 extern int efi_loglevel;
 extern int efi_mem_encrypt;
 extern bool efi_novamap;
+extern const char *efi_quirk_cmdline;
 extern const efi_system_table_t *efi_system_table;
 
 typedef union efi_dxe_services_table efi_dxe_services_table_t;

---
base-commit: 697ced232513751c6924629ef8765911e613fd1c
change-id: 20261205-wip-obbardc-qcom-x13s-nopauth-74777fd2759f

Best regards,
--  
Christopher Obbard

