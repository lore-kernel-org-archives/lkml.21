Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146561;
	b=ZsfLwy/cMRYIp5T8Z/O2HG2HFg8qYgbfSIfJJwVNzZHAMT4BVlAN96hNTO5tI6adGyk0
	 kn+rbms1RIWm/Fwa7v9sBA8J2cMErPJnQ2xa41uhGPT25NlfpyTKJhCmhAHBsfeA8brKT
	 F3owpkU6ZtL23rfYk8uLeXwA0ET4PITEnZ82r1yaSOu6B0rXjVZ8ZwSbucV2obBqxlIGH
	 PAFRfee3ulwnIuGqI6x7UFOjXHVj1ToLLtiPCIa5KcHhK9Yws7qHleKEJ5CaQxMqCpz9j
	 y59vtm0wEklD7JTa6H+QwC1y1uBNpVdrUJUeFCMNmBmVBBanFcHNGtZDwGXk66ir04Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UNoGqrX6L1eFr2fNyeF+tW8mlYlgvo2C/oITZD/jjrY=;
	b=Z+9uxCgufjGU9kEfjdusp3chmcq7IJAoNskAmVYjfeFUKvShjrLVi7+eirv36mT4N+kx
	 lsyeuVLhVt4IEutiUFGd01Y4IdtJwj4eGLGArfL+cdVMxF5oY96SZ9Ht0Ys4mP0AFU98Y
	 mrTizoMeBjsVfN84Imj6N2Xevv+ZZ8PpPDRYdzUd3AVTtxXt9vG7ukWF2DS/jzt/yhjFm
	 EMV+OUcEQffa6oBjdf47AqsPQbj3uS9HE+pCI4XaELuLySpZjR3JsSMXGSj7TToH8AnM5
	 PuNMSylqVoQvsax5pcKIqmbJRoQaK1uT/NNFaeZMnHk/Q4xHxWJM4Xr0VfZcjMY+Thw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IsS3NZM5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpAS2bSO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A8B606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IsS3NZM5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpAS2bSO
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6jRI085459
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 17:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=UNoGqrX6L1e
	Fr2fNyeF+tW8mlYlgvo2C/oITZD/jjrY=; b=IsS3NZM5gfug9OLJLrIvqBAOirw
	k1utdfqzRTcyZisMeo1nyR6c8zIZ4RQba1vD/vUj9kANvzcxyzrca/Vc3tYZ3Fal
	Qp89ay1QBiuMW9gJu3QVcdTnAl0obQ9OHBqQQtDrRknVE/Ltj3/wQH2pQk4ajaVu
	zSY7ujjJnQe7dIoTe9fQ5u4B+FZaL+iSDMAXfmIVbvHczwLHI9uTm3H2wVpIYTfE
	2Brl51aTB3Gr3ZvcL5YbFT0htTTvVpQcegJxd716dmdL9afcNMdNbxiGaR4/WHZA
	xlAZuuU/G61J9X0Cb93yu11ndWNUTouP2+5m+NEwSUzSIaKwu8Wv+plB5cg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw79qj6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:35:59 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2eba206f4so6404497137.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796146559; x=1796751359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNoGqrX6L1eFr2fNyeF+tW8mlYlgvo2C/oITZD/jjrY=;
        b=OpAS2bSO5arhfsBHB1vnAtkLIdYDb4UkwPh+vV9S7sa77ziAk37C3aZPhXqqOzgj55
         Kh5iPmVoz7FOzpYmirZVv1UmuQiBdkj3Zp5pMkzHN1YN6NgJuQRwiSjHQ+afI9NDq+ud
         JKGGXD7iYnj+DMtUZSiQXVqzjxWVnWtaXaPdXOHNIk9X87fb/7njH6RkBehjXuPULi33
         6LH+JseGyXDe3deOAPtAo0cighPnrOYONAKUtScEQ0bzEqwijU9Ti5D3tPvGrl7pw+GY
         T+WOjEMgL7kiSaLRJx5QCzn8K4UcBIrJelFFEsYgKcDwLdqsEcngqv/6UAWKTukONaoV
         jaSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146559; x=1796751359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UNoGqrX6L1eFr2fNyeF+tW8mlYlgvo2C/oITZD/jjrY=;
        b=VUurA5lDb+jfzHI/REZl1HI99US5NHBPseMrFFpYll1uE90BnK52gD0Fc7KI6GHp2u
         5DvRDWzuPb3OrqAVnX+5j5Ybz+e3drNUlf8vNty8eVL7xhtEfGTxqjhEfgRybeyECHGm
         wVbMlpLdVdCivKhXEdkvBv621EOjXPvTfZibdJOPxOUGDYOPVtyzApQr7s8AJhap+2vX
         a+jek0y6Y/sA1xZd1baWDugo+nfLszPlRjNrQfjwpUwD1S5L5N/o1aZKEXWUOLg4D2u5
         sqKVmUADjJ+3le6IFzqutdictKFgryFNhRMgYAln5NbFhEFgLi0j/Mvxd+2KQRYJYkmE
         q92Q==
X-Forwarded-Encrypted: i=1; AL+hErHVgHl2qnBj8oaCkTVnqNgCXmqHMHn5zb0GzrilhVUzypBEJ523B1n5tzqGbb3uxi75tGHVtzCcMi0UT54=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sqZgSOcjWwp2trVYPbhXuPN+6kOUKHoBk97rQPGhqXSMFOO7p
	ryR5MXZEFb523WH4MXw7+xf7bhKY9r+WkLbQBhg8ePq8PCmW3VK21rCat3SwLKPDzziTd+YApjH
	J8F6gvd3pfRVn/uQmRc5chn4Qsp0iOL6yCxWsYCWpSw7Nn7feTROqgBArnEnpC1AxBxM=
X-Gm-Gg: AZFdTZfarQ3li0Tyg/sSseuS8ANdtykCNdNPT62C7JG2pFebHmU1f2tY52CX3Jyilbc
	LloMD56LeSOVPWGeSoBQtD1Dq2uVoosFpwTvtC/sB5fkMjl866fZpY7h8h6rTvwBIL/QnqUZjAa
	SKM049udLMABZz0KQen/fllvW07MSWVT/W/sjMXt2tdgmIhKnCysoHWTyOYmo1sne39IFfJGCGp
	3c/ufP3Nc88h7OJPkG1VX4NwEQ0WL8X/N49JoJjI+7Z8amSw5/aq+pjU1x3H7UKZHQ3IFwqoZwn
	ET1iGMNufKUrupMCe8hhdch6IiY9OlHgCqzTFVf2MKYtZBxzz4LE4fTaYxaTqO9r+mKL7WAtppC
	WLrWJYGIhngfpNTvsz0uqk8miwq00NRYKFaAzthci5uefpOpPBCB4efqn4yChuu30XnRbnNPEd5
	IUqvuw
X-Received: by 2002:a05:6102:54a1:b0:7c2:7a0:ae28 with SMTP id ada2fe7eead31-7d73966dae9mr25580366137.30.1796146558591;
        Tue, 01 Dec 2026 09:35:58 -0800 (PST)
X-Received: by 2002:a05:6102:54a1:b0:7c2:7a0:ae28 with SMTP id ada2fe7eead31-7d73966dae9mr25580328137.30.1796146558074;
        Tue, 01 Dec 2026 09:35:58 -0800 (PST)
Received: from QCOM-WFsSr66Fqw.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm339386455e9.0.2026.12.01.09.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:35:56 -0800 (PST)
From: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
To: "Michael S . Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: virtualization@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org, Eugenio Perez <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Vasilii Ianikeev <vasilii.ianikeev@oss.qualcomm.com>,
        Aiswarya Cyriac <aiswarya.cyriac@oss.qualcomm.com>,
        Anton Yakovlev <anton.yakovlev@oss.qualcomm.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
        Igor Skalkin <igor.skalkin@oss.qualcomm.com>
Subject: [RFC PATCH v2 0/7] virtio-usb: add dual-role virtio USB driver
Date: Tue,  1 Dec 2026 18:35:29 +0100
Message-ID: <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260924160907.145405-1-igor.skalkin@oss.qualcomm.com>
References: <20260924160907.145405-1-igor.skalkin@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX0Vr/dLAMeMQJ
 KZTW0gxzKmfMuq98k+iiZeTvAY9VaUDclM1yrLav6HPYfhFd/baJ0R6j46F6zZTG234IjYSJVfl
 x3u8uPWe3lOtrLJGdlcPbXq0bQUlHY8Q2lWXH2MFBlcgKC/XJT9JSiTTdG/O026nqO3zkFVh8hU
 /kUgH7FeBWYsXNvdeE0T64l8cfQe5zICEn84Y+Z1Q7d/rxfZrHIj7PZseZGx4sUIdylfS+NgvKn
 mTfMSmdN0WxDzPYmUmyPElVkGqnu0iquFiy9OwweeRyJ9LLn3uy0wuBH/ad+esOkZWRmguCUk6v
 i7ToBxI4OHpReSOZMq2siehIY87D5mTztWQjbU8vtxBGpn+dr6bio4d3lZvSV1m6SnF7YNZOmUF
 C3W3KLmps/Ha/dNrIgUHjRwlj6RF6+voGfUsBO/7u49OWwpzUoq3+NRAFM8QWInZIGSsWvTTIHi
 KSn1YU//EBIIwy84WBg==
X-Proofpoint-ORIG-GUID: vb-J0RDvR6rxKO4EyHpBDhSwsXgzQQr_
X-Proofpoint-GUID: vb-J0RDvR6rxKO4EyHpBDhSwsXgzQQr_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX8eL1QGFn8w6r
 ZSvPSM57aOe25E+00kPCWUcqbpwJx/UjBY9G3Kh+szs0b+XQonSQPeMX+U4Tc6iyMtsjr0xqBfx
 bu1PWSVHAkSPemrRGKcEL44rfVEW3zg=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f057f cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=baISRJ5csSEsXvGxrioA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010070

This series adds a driver for the virtio USB device: a dual-role
paravirtualized USB controller. Each port of the device is either a
USB host controller port, backed by a per-port HS+SS usb_hcd pair, or
a USB device controller (UDC). Dual-role ports can switch between the
two roles at runtime, and the switch is exposed through the USB role
switch class. This is a device-driven role switch, not USB OTG:
there is no HNP/SRP, ID pin or OTG descriptor involved.

The device is described in the virtio-usb specification proposal,
currently at RFC v3 on virtio-comment:

  https://lore.kernel.org/virtio-comment/20260611130826.287372-1-vasilii.ianikeev@oss.qualcomm.com/T/

This series is an RFC because the specification is still under
review. The protocol header in patch 2 follows spec RFC v3.

The driver was tested against two device backends: a proprietary one
and one based on QEMU. The QEMU backend is currently under review and
will be sent upstream soon.

Series layout:

 - 1/7 syncs the device ID (49) from the virtio specification into
   virtio_ids.h. The driver does not build without it.
 - 2/7 adds the protocol header and the driver skeleton.
 - 3/7 and 4/7 add the host and the device role.
 - 5/7 adds the per-port role query, which is needed when the device
   offers both roles.
 - 6/7 adds runtime host/device role switching.
 - 7/7 lets the device supply a name prefix for a port's UDC.

Changes since v1:

 - Marked as RFC, since the specification is still under review.
 - Rebased onto v7.4-rc5. The virtio_ids.h patch is now part of the
   series (1/7).
 - Series restructured: v1 6/8 ("rework endpoint lifecycle to an
   async split-phase state machine") and v1 7/8 ("add SuperSpeed
   device-role support") are folded into the device role patch
   (4/7). The OTG patches are renamed to "per-port role query" (5/7)
   and "host/device role switch" (6/7).
 - checkpatch, sparse and kernel-doc cleanups throughout.

 [2/7] protocol header and skeleton
 - uapi enums converted to explicit #defines.
 - OTG naming replaced by role naming: VIRTIO_USB_VQ_ROLE_*,
   VIRTIO_USB_CMD_ROLE_GET/SET, struct virtio_usb_role_set carrying
   the target role, struct virtio_usb_role_info,
   VIRTIO_USB_EVT_ROLE_CHANGE.
 - Host port event field port_id renamed to port.
 - VIRTIO_USB_SPEED_WIRELESS dropped; VIRTIO_USB_USB_SPEED_SUPER
   renamed to VIRTIO_USB_SPEED_SUPER.
 - uapi header relicensed from BSD-3-Clause to GPL-2.0-or-later
   WITH Linux-syscall-note, like the rest of the driver.

 [3/7] host role
 - The cmd_timeout_ms module parameter is removed; the command
   timeout is the constant VIRTIO_USB_CMD_TIMEOUT_MS (1 s).
 - Each data submission gets a tag from a per-device 64-bit counter,
   and HOST_CANCEL refers to that tag instead of the URB address,
   which could match a reused allocation.
 - Fixed a race where dequeue ran before the URB was on the data
   virtqueue: the HOST_CANCEL matched nothing on the device, so the
   URB was never cancelled. Dequeue now only records the cancel, and
   enqueue sends it once the URB is queued.
 - skip_phy_initialization is now also set on the SuperSpeed HCD.

 [4/7] device role
 - Folds in v1 6/8: an explicit endpoint state machine, with
   workqueues and a pending request queue, so that the
   usb_ep_ops/usb_gadget_ops callbacks never sleep. No gadget core
   change is needed.
 - Folds in v1 7/8: max_speed is taken from the BIND event, EP0
   maxpacket is set for SS/SSP, and the SS endpoint companion
   descriptor is validated and sent with EP_ENABLE.
 - DEV_CANCEL uses a per-submission tag instead of the request
   address.
 - Fixed the same early-cancel race as on the host side. A stale
   cancel is dropped if the request has completed and been queued
   again.
 - ep_queue() on a halted endpoint returns the error without giving
   the request back, which avoids recursion with gadget drivers that
   resubmit from their completion handler.
 - Events with non-zero reserved padding are rejected.
 - UNBIND flushes the endpoint work before freeing the endpoints
   (use-after-free fix).

 [5/7] per-port role query (was: OTG role query)
 - otg.c/otg.h renamed to role_switch.c/role_switch.h, otg_* to
   virtio_usb_rsw_*, is_otg to is_dual_role.
 - The ROLE_* queues are created only when both roles are
   negotiated.

 [6/7] host/device role switch (was: OTG role-switching)
 - Role switches work in both directions from the guest. The role
   switch set callback sends ROLE_SET with the target role, then
   reads the role back with ROLE_GET and follows it, even if
   ROLE_SET failed. v1 could only request device-to-host,
   asynchronously, and carried no target role.
 - ROLE_CHANGE events and guest requests share one resync path,
   serialized by a per-port mutex.
 - Host port events that arrive before the HCD is installed are
   stored per port and replayed once it is. v1 dropped them.
 - On remove, the role switches are unregistered and the role event
   work is cancelled before the queues are stopped.
 - Probe runs the event workers once after setting started, so
   events delivered during probe are not lost.

 [7/7] UDC name prefix
 - No functional change.

v1: https://lore.kernel.org/all/20260924160907.145405-1-igor.skalkin@oss.qualcomm.com/

Aiswarya Cyriac (3):
  virtio-usb: add protocol header and skeleton dual-role driver
  virtio-usb: add host role (USB Host Controller) support
  virtio-usb: add device role (USB Device Controller) support

Igor Skalkin (4):
  uapi: virtio_ids: reserve ID for virtio USB device
  virtio-usb: add per-port role query support
  virtio-usb: add host/device role switch support
  virtio-usb: support a guest UDC name prefix from the bind event

 MAINTAINERS                          |   10 +
 drivers/usb/Kconfig                  |    2 +
 drivers/usb/Makefile                 |    1 +
 drivers/usb/virtio_usb/Kconfig       |   15 +
 drivers/usb/virtio_usb/Makefile      |    9 +
 drivers/usb/virtio_usb/controller.c  |  437 ++++++
 drivers/usb/virtio_usb/controller.h  |  185 +++
 drivers/usb/virtio_usb/device.c      | 2055 ++++++++++++++++++++++++++
 drivers/usb/virtio_usb/device.h      |  126 ++
 drivers/usb/virtio_usb/host.c        | 1555 +++++++++++++++++++
 drivers/usb/virtio_usb/host.h        |  244 +++
 drivers/usb/virtio_usb/role_switch.c |  502 +++++++
 drivers/usb/virtio_usb/role_switch.h |   40 +
 drivers/usb/virtio_usb/vq_common.c   |  747 ++++++++++
 drivers/usb/virtio_usb/vq_common.h   |  163 ++
 include/uapi/linux/virtio_ids.h      |    1 +
 include/uapi/linux/virtio_usb.h      |  321 ++++
 17 files changed, 6413 insertions(+)
 create mode 100644 drivers/usb/virtio_usb/Kconfig
 create mode 100644 drivers/usb/virtio_usb/Makefile
 create mode 100644 drivers/usb/virtio_usb/controller.c
 create mode 100644 drivers/usb/virtio_usb/controller.h
 create mode 100644 drivers/usb/virtio_usb/device.c
 create mode 100644 drivers/usb/virtio_usb/device.h
 create mode 100644 drivers/usb/virtio_usb/host.c
 create mode 100644 drivers/usb/virtio_usb/host.h
 create mode 100644 drivers/usb/virtio_usb/role_switch.c
 create mode 100644 drivers/usb/virtio_usb/role_switch.h
 create mode 100644 drivers/usb/virtio_usb/vq_common.c
 create mode 100644 drivers/usb/virtio_usb/vq_common.h
 create mode 100644 include/uapi/linux/virtio_usb.h


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.49.0

