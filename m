Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146565;
	b=cbaBLrXBY85UL7Bz6iKLgkIGJGHV+BrHuT0whwZCktfdwTdGrh4HYjxOF0OAlhIQ3nNh
	 HaiNSCI/YwozR8zvDUh999Jf9GwL8TaIIC7FsstGRfFvKtPUt4hIka4V0XSJVZ2mbsV6t
	 Gdbqp2AmDmG9Qt71mt8hRW+IjYdHwBJ0bcjsNXPulsQAsik4FgZo0oxTQT0HjD1Ik7+je
	 N2TWmCBz9Tf4k1sbuzI0hC3gzv5SMX7ux3Uomj/S4zaaA18CpUNIGNg2jER8RWFm8UP/4
	 55Vh5v62hFtKPZaPBa79uIopCgHRz/sDVvx4ZbNcZg0H+V2fgQC0bcZr+0TDXOeWqww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+VsoeiMMejUw5FbZ8X/K5MliILLRcEniG00ARg9o+dA=;
	b=G8GY489j0cZSJFOx4ymR591n3ITHHHNmxuz703X32qFjDIYrPsJpmluA2E9FevNQVFRe
	 +4L35C8z4/UDA3d1wg+khvQZnRZ3nqSMeciGs77wT2apjsvcFURFPreXJcWhPfCpTJSzF
	 nERIcmvSg/Llrd9WEhiXjj34V6n1fXd650m8+TCPYIcnAM+xkYg9R7LWCRzYOaObvplbQ
	 NhgopsisZRvul0i4UyVqxYJ+GZaFkpKl9ivJlfirBa6kv/H2xt5dfLw7HC/FMxVkU2vz2
	 d0P78svYBCWo80d3GYD6dd6EaNtbCUI1c3k0v91OW6QXjR7lOHQ7lXPDW8NDBL1mHdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hF28+/Jh";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CQg+S8A3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD0A606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CD0A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hF28+/Jh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CQg+S8A3
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6pnZ1079492
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 17:36:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+VsoeiMMejU
	w5FbZ8X/K5MliILLRcEniG00ARg9o+dA=; b=hF28+/Jh6zlmbk2d4hMymhEeVWf
	ZGLHQ3eL1ukdbCu9XYJTXgohCSnxD0eyziiWwgJVX7sw9ovj21SyKUeHso7Dfj33
	62lhJiTFw7bx7m6zkArMBlMYiqKyPrnslfVpqOdCT8gQt9VBLfMIDlz8hE22P7TH
	uEKRFztdqXGVrakw64iKvVG2rydkhhPIISETfosSUWCfADLEziu3PXEBjFQitkF5
	MPvNiKn2I04jr7wtWIIa6z9ha3fvLJmi0uQEWc9tP+9KwdRvE11QDcO8T+pH0qNz
	F1KyW0kmNODC+GEiI+lhkQ/ybd0Ba5tqhCyLip5BBEwsSLcJmhNfDdRXpCg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth34w6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:36:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94961ed97d6so1981854785a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:36:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796146563; x=1796751363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+VsoeiMMejUw5FbZ8X/K5MliILLRcEniG00ARg9o+dA=;
        b=CQg+S8A3aFB+pPXNrL5AfMshgCqkcLBWLJdQUk3JrL6txpRjEu6xKcSHcryw4fegnA
         B/F2MUfRouwRiloCJNhYwyBCpnY+GBp/0q6jSDDYAdBCLmipzyF3Z8iz6w+dTdRvnB7M
         NO1mMiPsbMQxMJS3hbNmTjuuwotzXY1PZ0cExIbuLnQGmabqWWuAxYU28EFqueG8Dtg6
         DuRplcE6f6pV2uJcht/9PzmgIDpbfmxYceBw0LCktaSHvaDAfNwqEtmEeVgpdIW6LWXK
         1ylryxqitbJgdqyna1TcX73fcb4XAjNdJb3DuOvkSYgu1YYVKHpuSrcHqX0BADS+WF/d
         N3MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146563; x=1796751363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+VsoeiMMejUw5FbZ8X/K5MliILLRcEniG00ARg9o+dA=;
        b=CTubTLjC2iwF01akWL6BpwFaAn1OxtGpWPZ+aWsEG111ocjAcz69MqeQwQpndteNuS
         AhqtDtIZYbci+NQ5syTiQLkxmfd3rvaU6a/8bAb9/L3my2EmwLoKnu+g0vW0qOd8ygZT
         MwagOwuAUeVssBtvdbptZe4sWNRj4EfwWrtxhMKO6wA0DNbsEaWAxGUfypc/c9Iwj+vE
         J+hEyVIR2BTISu8mZIkQ47ZbhRMkTRF4kUidZt5DVDv0qtINspAFp2//jXhl65AaBrg1
         uT1ts68D3++b1syny7XlSKo3W3eGQGJIUDguisStdkpzq2GmiaNJMury9ieDUbJV+TeV
         aaQw==
X-Forwarded-Encrypted: i=1; AL+hErGpsDESaUCeXJ6nqZb/42KWuK+sT+8cOkURJL/5pQqxREn+qECzEzB60dUDraV+zZ6hFY7lHjvm+/CD6tk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pu0C9CoMeqBEmJd77A//jaLkudS17WvylG2BdbIXUitv4IQMr
	mLdNRdCuCNMTC6ystct9lzT8JxfZQ/KKYWd74SoeXwgUBQudbVDM90KNfALWkf7t7r/jbvXg+6X
	ZJhsATIDQ018uDmIjakyAjfBfpnVXPvad7XDiBz71rz1jDG4NdBIcvLFOBUk1iTtLe/Q=
X-Gm-Gg: AZFdTZd3aOCz1F/p23dJtY0WtpQ85bkSVyntqaSvjp/UZw1wtmSB3vUAPReDgF3Tyuv
	3N64h1PJIsozKbjKuQcFpf5JL/EQ1Nh4XtH85d4d3V9gRlQQ57Cxep9MPQdAE/XjuD5oUhrlg9l
	bqhwMYVxMxK5pWwoU64bzCXz00dNvNxUkWfJfYglDukIv0kg9Xy0KP/Lgu28jnBfytCRssteLSA
	XUugysDkXNHb2wcV9wFEFSK3bb8zE0CEBL4X1wvosj6OexDWv80RrObqHXEdUO1zPvVrGfOo/Sl
	QmlbitgnZvjDNcYHv2+dRMdRT4CqBs43XyH8aAB0TedJfvoqxuwJ1WkkDiduY1JmPTBcOqYEAPj
	h5vcDdfePVxL5xId5Sng1G+7S7K+TLdXkGbhdqyGJcwrbgYycPw1nmHPX67ys81f4A5qYv8QoUj
	TC/cIX
X-Received: by 2002:a05:620a:444f:b0:949:6f45:8244 with SMTP id af79cd13be357-949b3843706mr6434834585a.40.1796146562929;
        Tue, 01 Dec 2026 09:36:02 -0800 (PST)
X-Received: by 2002:a05:620a:444f:b0:949:6f45:8244 with SMTP id af79cd13be357-949b3843706mr6434826085a.40.1796146562307;
        Tue, 01 Dec 2026 09:36:02 -0800 (PST)
Received: from QCOM-WFsSr66Fqw.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm339386455e9.0.2026.12.01.09.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:36:01 -0800 (PST)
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
Subject: [RFC PATCH v2 2/7] virtio-usb: add protocol header and skeleton dual-role driver
Date: Tue,  1 Dec 2026 18:35:31 +0100
Message-ID: <50920b37d1ea7344ca50350c2bf795beec0c927c.1796144390.git.igor.skalkin@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
References: <20260924160907.145405-1-igor.skalkin@oss.qualcomm.com> <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: Bp4smkCZt8JCqiLmpC6Pe1xEOIGyG4PT
X-Proofpoint-GUID: Bp4smkCZt8JCqiLmpC6Pe1xEOIGyG4PT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX4kojiJXivdaK
 H7D83k7q1No5Lc6nJaJaiWIUU1yd9wIvbZaumganv1OgrwsjMkBIoJVH6SVfPwu7L8OIM9D4CAx
 qd5cQruqsfIaav7EQtfo4Hma6Bk4nfk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfXxJRTX0sBIgcM
 S+Z7qyGWcDd88mMt58YW+2vm4sAIRbHkrqnbfhWookERMYJ9uiIhC9aF6MXZGUSZwleKVcCD525
 mpaaGpbvzmYRygZUcN51Rp6kKfYfqamvAVNWbKZMr9bnaVTTsdWVKf/WumUlDIpuTG9BcMQYMng
 JofG0hkaewt0EN+svgc2GStjOWHHAQp2S+XWEhuPqycnFSYigjOTmp9mZ/j5dNY4qYFTVTt+QNZ
 ms2Cun4XoyC071H8kb5qRA6LnGUPn7Xr1afgTLFfHqstH28S8Ua+yY36QAnpiIjdQlfYSFWRZbZ
 WqLZSYbb1wnWAS3BtPOUGz0SD0zN6LY8Jf3ipCDut70EIT7fTdot0TT2mPyei9iNVxizGGslqA1
 EBUzF3EElgaoUryezYxO2nL9lN/qLQ7tPZ3/0N8P72T3P5zPHXOcquQfuTU8KGSL/UDvtjwBLVz
 VrxIbzhYV7eMVionW/g==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0f0584 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=R2wzjE97snO4uT4AjDAA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1011 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010070

From: Aiswarya Cyriac <aiswarya.cyriac@oss.qualcomm.com>

Add the virtio_usb device and virtqueue-wrapper skeleton, the
protocol header shared with the vhost gadget driver and userspace
backend, and probe()/remove() plumbing with no role support yet.

Introduce a per-port virtio_usb_port array (vports[]), sized to the
device's negotiated port count, ahead of any code that actually
populates or reads it. Every later commit that adds a role to a port
(host or device) or role switching builds on this same array from
the start, instead of the host, device, and role-switch code each
growing their own separate port-indexed storage that later has to
be reconciled.

All wire-protocol constants in the uapi header use explicit #define
values rather than enums, matching virtio_rtc.h's style, since these
values go out over the wire and must not depend on implicit
enum auto-increment (Documentation/process/botching-up-ioctls.rst).

Signed-off-by: Aiswarya Cyriac <aiswarya.cyriac@oss.qualcomm.com>
Co-developed-by: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
Signed-off-by: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
---
 MAINTAINERS                         |  10 +
 drivers/usb/Kconfig                 |   2 +
 drivers/usb/Makefile                |   1 +
 drivers/usb/virtio_usb/Kconfig      |  13 ++
 drivers/usb/virtio_usb/Makefile     |   5 +
 drivers/usb/virtio_usb/controller.c | 155 ++++++++++++++++
 drivers/usb/virtio_usb/controller.h |  84 +++++++++
 include/uapi/linux/virtio_usb.h     | 278 ++++++++++++++++++++++++++++
 8 files changed, 548 insertions(+)
 create mode 100644 drivers/usb/virtio_usb/Kconfig
 create mode 100644 drivers/usb/virtio_usb/Makefile
 create mode 100644 drivers/usb/virtio_usb/controller.c
 create mode 100644 drivers/usb/virtio_usb/controller.h
 create mode 100644 include/uapi/linux/virtio_usb.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..845bc1842249 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29809,6 +29809,16 @@ S:	Maintained
 F:	drivers/spi/spi-virtio.c
 F:	include/uapi/linux/virtio_spi.h
 
+VIRTIO USB DRIVER
+M:	Igor Skalkin <igor.skalkin@oss.qualcomm.com>
+M:	Aiswarya Cyriac <aiswarya.cyriac@oss.qualcomm.com>
+M:	Vasilii Ianikeev <vasilii.ianikeev@oss.qualcomm.com>
+L:	virtualization@lists.linux.dev
+L:	linux-usb@vger.kernel.org
+S:	Maintained
+F:	drivers/usb/virtio_usb/
+F:	include/uapi/linux/virtio_usb.h
+
 VIRTUAL BOX GUEST DEVICE DRIVER
 M:	Hans de Goede <hansg@kernel.org>
 M:	Arnd Bergmann <arnd@arndb.de>
diff --git a/drivers/usb/Kconfig b/drivers/usb/Kconfig
index abf8c6cdea9e..68076db03203 100644
--- a/drivers/usb/Kconfig
+++ b/drivers/usb/Kconfig
@@ -139,6 +139,8 @@ source "drivers/usb/chipidea/Kconfig"
 
 source "drivers/usb/isp1760/Kconfig"
 
+source "drivers/usb/virtio_usb/Kconfig"
+
 comment "USB port drivers"
 
 if USB
diff --git a/drivers/usb/Makefile b/drivers/usb/Makefile
index eecbd631fdab..f28a4b7989bf 100644
--- a/drivers/usb/Makefile
+++ b/drivers/usb/Makefile
@@ -12,6 +12,7 @@ obj-$(CONFIG_USB_SUPPORT)	+= phy/
 obj-$(CONFIG_USB_DWC3)		+= dwc3/
 obj-$(CONFIG_USB_DWC2)		+= dwc2/
 obj-$(CONFIG_USB_ISP1760)	+= isp1760/
+obj-$(CONFIG_USB_VIRTIO)	+= virtio_usb/
 
 obj-$(CONFIG_USB_CDNS_SUPPORT)	+= cdns3/
 
diff --git a/drivers/usb/virtio_usb/Kconfig b/drivers/usb/virtio_usb/Kconfig
new file mode 100644
index 000000000000..0cc5df26151c
--- /dev/null
+++ b/drivers/usb/virtio_usb/Kconfig
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+config USB_VIRTIO
+	tristate "Virtio USB controller support"
+	depends on VIRTIO && USB && USB_GADGET
+	help
+	  This driver supports the virtio USB device, a paravirtualized
+	  dual-role USB controller. Each port of the device acts either
+	  as a USB host controller port or as a USB device controller
+	  (UDC).
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called virtio-usb.
diff --git a/drivers/usb/virtio_usb/Makefile b/drivers/usb/virtio_usb/Makefile
new file mode 100644
index 000000000000..38aa6a822366
--- /dev/null
+++ b/drivers/usb/virtio_usb/Makefile
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+obj-$(CONFIG_USB_VIRTIO)	+= virtio-usb.o
+
+virtio-usb-y := controller.o
diff --git a/drivers/usb/virtio_usb/controller.c b/drivers/usb/virtio_usb/controller.c
new file mode 100644
index 000000000000..4fcf3d7a6107
--- /dev/null
+++ b/drivers/usb/virtio_usb/controller.c
@@ -0,0 +1,155 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * virtio_usb: VirtIO USB device
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/module.h>
+#include <linux/virtio_ids.h>
+
+#include "controller.h"
+
+/**
+ * virtio_usb_find_vqs() - Enumerate and initialize all virtqueues.
+ * @vusb: VirtIO usb device.
+ *
+ * Context: Any context.
+ * Return: 0 on success, -errno on failure.
+ */
+static int virtio_usb_find_vqs(struct virtio_usb *vusb)
+{
+	unsigned int nvqs = vusb->nvqs, i;
+	struct virtqueue **vqs = NULL;
+	int rc = -ENOMEM;
+
+	vqs = kcalloc(nvqs, sizeof(void *), GFP_KERNEL);
+	if (!vqs)
+		return -ENOMEM;
+
+	struct virtqueue_info *vqs_info =
+		kcalloc(nvqs, sizeof(*vqs_info), GFP_KERNEL);
+	if (!vqs_info) {
+		rc = -ENOMEM;
+		goto on_exit;
+	}
+	for (i = 0; i < nvqs; i++) {
+		vqs_info[i].name = vusb->vqueues[i].name;
+		vqs_info[i].callback = vusb->vqueues[i].callback;
+	}
+	rc = virtio_find_vqs(vusb->vdev, nvqs, vqs, vqs_info, NULL);
+
+	kfree(vqs_info);
+
+	for (i = 0; i < nvqs; i++) {
+		vusb->vqueues[i].vqueue = vqs[i];
+		spin_lock_init(&vusb->vqueues[i].lock);
+	}
+on_exit:
+	kfree(vqs);
+	return rc;
+}
+
+/**
+ * virtio_usb_validate() - Validate if the device can be started.
+ * @vdev: VirtIO parent device.
+ *
+ * Context: Any context.
+ * Return: 0 on success, -EINVAL on failure.
+ */
+static int virtio_usb_validate(struct virtio_device *vdev)
+{
+	if (!vdev->config->get) {
+		dev_err(&vdev->dev, "configuration access disabled\n");
+		return -EINVAL;
+	}
+
+	if (!virtio_has_feature(vdev, VIRTIO_F_VERSION_1)) {
+		dev_err(&vdev->dev,
+			"device does not comply with spec version 1.x\n");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+/**
+ * virtio_usb_probe() - Probe VirtIO usb controller.
+ * @vdev: VirtIO parent device.
+ *
+ * Context: Any context that permits to sleep.
+ * Return: 0 on success, -errno on failure.
+ */
+static int virtio_usb_probe(struct virtio_device *vdev)
+{
+	struct virtio_usb *vusb;
+	unsigned int nvqs = 0;
+	int rc = 0;
+
+	vusb = devm_kzalloc(&vdev->dev, sizeof(*vusb), GFP_KERNEL);
+	if (!vusb)
+		return -ENOMEM;
+
+	vusb->vdev = vdev;
+	vdev->priv = vusb;
+
+	virtio_cread_le(vdev, struct virtio_usb_config, ports, &vusb->nports);
+
+	vusb->vports = devm_kcalloc(&vdev->dev, vusb->nports,
+				    sizeof(*vusb->vports), GFP_KERNEL);
+	if (!vusb->vports)
+		return -ENOMEM;
+
+	vusb->vqueues = devm_kcalloc(&vdev->dev, nvqs, sizeof(*vusb->vqueues),
+				     GFP_KERNEL);
+	if (!vusb->vqueues)
+		return -ENOMEM;
+
+	vusb->nvqs = nvqs;
+
+	rc = virtio_usb_find_vqs(vusb);
+	if (rc)
+		goto on_exit;
+
+	virtio_device_ready(vdev);
+
+on_exit:
+	return rc;
+}
+
+/**
+ * virtio_usb_remove() - Remove VirtIO usb device.
+ * @vdev: VirtIO parent device.
+ *
+ * Context: Any context that permits to sleep.
+ */
+static void virtio_usb_remove(struct virtio_device *vdev)
+{
+	struct virtio_usb *vusb = vdev->priv;
+	int i;
+
+	virtio_reset_device(vdev);
+	for (i = 0; i < vusb->nvqs; i++)
+		vusb->vqueues[i].stop(vusb, &vusb->vqueues[i]);
+
+	vdev->config->del_vqs(vdev);
+}
+
+static const struct virtio_device_id id_table[] = {
+	{ VIRTIO_ID_USB, VIRTIO_DEV_ANY_ID },
+	{ 0 },
+};
+
+static struct virtio_driver virtio_usb_driver = {
+	.driver.name = KBUILD_MODNAME,
+	.id_table = id_table,
+	.validate = virtio_usb_validate,
+	.probe = virtio_usb_probe,
+	.remove = virtio_usb_remove,
+};
+
+module_virtio_driver(virtio_usb_driver);
+
+MODULE_DEVICE_TABLE(virtio, id_table);
+MODULE_DESCRIPTION("Dual-role virtio-usb controller driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/usb/virtio_usb/controller.h b/drivers/usb/virtio_usb/controller.h
new file mode 100644
index 000000000000..5a47c9ca52ad
--- /dev/null
+++ b/drivers/usb/virtio_usb/controller.h
@@ -0,0 +1,84 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * virtio-usb: Virtio usb device
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef VIRTIO_USB_CONTROLLER_H
+#define VIRTIO_USB_CONTROLLER_H
+
+#include <linux/slab.h>
+#include <linux/virtio.h>
+#include <linux/virtio_config.h>
+
+#include <linux/virtio_usb.h>
+
+/**
+ * struct virtio_usb_port - Per-virtual-port state.
+ * @role: Role of this port (VIRTIO_USB_ROLE_HOST or _DEVICE), once a
+ *        role-providing commit has assigned it. Unused for now - this
+ *        struct is deliberately introduced ahead of any code that
+ *        populates or reads @role, so that every later commit that adds
+ *        a role (host, device) or role switching can build on this same
+ *        per-port array from the start instead of each reinventing its
+ *        own port-indexed storage.
+ */
+struct virtio_usb_port {
+	unsigned int role;
+};
+
+/**
+ * struct virtio_usb - VirtIO USB device.
+ * @vdev: Underlying virtio device
+ * @vqueues: Array of virtqueue wrappers.
+ * @vports: Array of per-port structures, one entry per virtual port.
+ * @nports: number of supported ports
+ * @nvqs: number of virtqueues for the device
+ */
+struct virtio_usb {
+	struct virtio_device *vdev;
+	struct virtio_usb_queue *vqueues;
+	struct virtio_usb_port *vports;
+	unsigned int nports;
+	u32 nvqs;
+};
+
+/**
+ * struct virtio_usb_queue - Virtqueue wrapper structure.
+ * @name: Name of the virtqueue.
+ * @callback: Used to synchronize access to a virtqueue.
+ * @vqueue: Underlying virtqueue.
+ * @lock: Used to synchronize access to a virtqueue.
+ * @process: queue process callback function
+ * @stop: queue stop callback function
+ */
+struct virtio_usb_queue {
+	const char *name;
+	vq_callback_t *callback;
+	struct virtqueue *vqueue;
+	spinlock_t lock;
+	void (*process)(struct virtio_usb *vusb, void *buf);
+	void (*stop)(struct virtio_usb *vusb, struct virtio_usb_queue *vq);
+};
+
+/**
+ * struct virtio_usb_vq_desc - Read-only virtqueue template.
+ * @name: Name of the virtqueue.
+ * @callback: Virtqueue notification callback function.
+ * @process: queue process callback function.
+ * @stop: queue stop callback function.
+ *
+ * Immutable per-role virtqueue description, copied into a fresh
+ * per-instance struct virtio_usb_queue during probe() instead of being
+ * shared directly - so that multiple probed virtio_usb instances never
+ * alias the same struct virtqueue.
+ */
+struct virtio_usb_vq_desc {
+	const char *name;
+	vq_callback_t *callback;
+	void (*process)(struct virtio_usb *vusb, void *buf);
+	void (*stop)(struct virtio_usb *vusb, struct virtio_usb_queue *vq);
+};
+
+#endif /* VIRTIO_USB_CONTROLLER_H */
diff --git a/include/uapi/linux/virtio_usb.h b/include/uapi/linux/virtio_usb.h
new file mode 100644
index 000000000000..c494ca94d1ff
--- /dev/null
+++ b/include/uapi/linux/virtio_usb.h
@@ -0,0 +1,278 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later WITH Linux-syscall-note */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef _UAPI_LINUX_VIRTIO_USB_H
+#define _UAPI_LINUX_VIRTIO_USB_H
+
+#include <linux/virtio_types.h>
+
+/*****************************************************************************
+ * FEATURE BITS
+ */
+/* Host controller is supported */
+#define VIRTIO_USB_F_HOST 0
+/* Device controller is supported */
+#define VIRTIO_USB_F_DEVICE 1
+/* Role switching is supported */
+#define VIRTIO_USB_F_SWITCH_ROLE 2
+
+/*****************************************************************************
+ * CONFIGURATION SPACE
+ */
+struct virtio_usb_config {
+	/* # of available ports */
+	__le32 ports;
+};
+
+/*****************************************************************************
+ * COMMON DEFINITIONS
+ */
+#define VIRTIO_USB_VQ_HOST_COMMAND 0
+#define VIRTIO_USB_VQ_HOST_EVENT 1
+#define VIRTIO_USB_VQ_HOST_DATA 2
+#define VIRTIO_USB_VQ_DEV_COMMAND 3
+#define VIRTIO_USB_VQ_DEV_EVENT 4
+#define VIRTIO_USB_VQ_DEV_DATA 5
+#define VIRTIO_USB_VQ_ROLE_COMMAND 6
+#define VIRTIO_USB_VQ_ROLE_EVENT 7
+#define VIRTIO_USB_VQ_MAX 8
+
+#define VIRTIO_USB_EP_CONTROL 0
+#define VIRTIO_USB_EP_INTERRUPT 1
+#define VIRTIO_USB_EP_BULK 2
+#define VIRTIO_USB_EP_ISOCHRONOUS 3
+
+#define VIRTIO_USB_S_OK 0
+#define VIRTIO_USB_S_ERR_BAD_MSG 1
+#define VIRTIO_USB_S_ERR_INTERNAL 2
+#define VIRTIO_USB_S_ERR_NO_DEVICE 3
+#define VIRTIO_USB_S_ERR_ISO_XFER 4
+#define VIRTIO_USB_S_ERR_ISO_BIG 5
+#define VIRTIO_USB_S_ERR_DATA_IN 6
+#define VIRTIO_USB_S_ERR_DATA_OUT 7
+#define VIRTIO_USB_S_ERR_MSG_SIZE 8
+#define VIRTIO_USB_S_ERR_OVERFLOW 9
+#define VIRTIO_USB_S_ERR_STALL 10
+#define VIRTIO_USB_S_ERR_SHORT_PKT 11
+#define VIRTIO_USB_S_ERR_CANCELLED 12
+#define VIRTIO_USB_S_ERR_HOST 13
+
+struct virtio_usb_cmd_status {
+	__le32 code; /* VIRTIO_USB_S_XXX */
+};
+
+/*****************************************************************************
+ * HOST COMMAND MESSAGES
+ */
+#define VIRTIO_USB_CMD_HOST_CANCEL 0
+#define VIRTIO_USB_CMD_HOST_STREAMS_ALLOC 1
+#define VIRTIO_USB_CMD_HOST_STREAMS_FREE 2
+
+struct virtio_usb_host_cmd_hdr {
+	__le32 code; /* VIRTIO_USB_CMD_HOST_XXX */
+	__le32 port; /* Port ID */
+};
+
+/* VIRTIO_USB_CMD_HOST_CANCEL */
+struct virtio_usb_host_cmd_cancel {
+	struct virtio_usb_host_cmd_hdr hdr;
+	__le64 tag;
+};
+
+/* VIRTIO_USB_CMD_HOST_STREAMS_ALLOC/FREE */
+struct virtio_usb_host_cmd_streams {
+	struct virtio_usb_host_cmd_hdr hdr;
+	__le32 number_of_streams;
+	__le32 number_of_eps;
+};
+
+/*****************************************************************************
+ * HOST EVENT MESSAGES
+ */
+#define VIRTIO_USB_EVT_HOST_PORT_CONNECTED 0
+#define VIRTIO_USB_EVT_HOST_PORT_DISCONNECTED 1
+
+/* VIRTIO_USB_EVT_HOST_PORT_CONNECTED/DISCONNECTED */
+#define VIRTIO_USB_SPEED_UNKNOWN 0
+#define VIRTIO_USB_SPEED_LOW 1
+#define VIRTIO_USB_SPEED_FULL 2 /* usb 1.1 */
+#define VIRTIO_USB_SPEED_HIGH 3 /* usb 2.0 */
+#define VIRTIO_USB_SPEED_SUPER 5 /* usb 3.0 */
+#define VIRTIO_USB_SPEED_SUPER_PLUS 6 /* usb 3.1 */
+
+struct virtio_usb_host_port_event {
+	__le32 code; /* VIRTIO_USB_EVT_HOST_PORT_XXX */
+	__le32 port_id;
+	__le32 speed; /* VIRTIO_USB_SPEED_XXX */
+	__le32 padding;
+};
+
+/*****************************************************************************
+ * DEVICE COMMAND MESSAGES
+ */
+#define VIRTIO_USB_CMD_DEV_GET_ENDPOINT_COUNT 0
+#define VIRTIO_USB_CMD_DEV_GET_ENDPOINT_INFO 1
+#define VIRTIO_USB_CMD_DEV_PULLUP 2
+#define VIRTIO_USB_CMD_DEV_VBUS_DRAW 3
+#define VIRTIO_USB_CMD_DEV_EP_ENABLE 4
+#define VIRTIO_USB_CMD_DEV_EP_DISABLE 5
+#define VIRTIO_USB_CMD_DEV_EP_SET_HALT 6
+#define VIRTIO_USB_CMD_DEV_EP_SET_WEDGE 7
+#define VIRTIO_USB_CMD_DEV_CANCEL 8
+
+struct virtio_usb_dev_cmd_hdr {
+	__le32 code; /* VIRTIO_USB_CMD_DEV_XXX */
+	__le16 port; /* Port ID */
+	__le16 endpoint; /* Endpoint ID */
+};
+
+/* VIRTIO_USB_CMD_DEV_GET_ENDPOINT_COUNT */
+struct virtio_usb_dev_cmd_ep_count {
+	struct virtio_usb_cmd_status status;
+	__le32 count; /* # of supported endpoints */
+};
+
+#define VIRTIO_USB_DIR_OUT 0
+#define VIRTIO_USB_DIR_IN 1
+
+#define VIRTIO_USB_EP_DIR_OUT 0
+#define VIRTIO_USB_EP_DIR_IN 0x80
+
+/*
+ * VIRTIO_USB_CMD_DEV_GET_ENDPOINT_INFO
+ *
+ * Response:
+ *     struct virtio_usb_cmd_status
+ *     struct virtio_usb_dev_ep_info [count]
+ */
+struct virtio_usb_dev_cmd_ep_info {
+	__le16 types; /* supported type bit map (1 << VIRTIO_USB_EP_XXX) */
+	__le16 directions; /* supported direction bit map (1 << VIRTIO_USB_DIR_XXX) */
+	__le16 maxpacket_limit;
+	__le16 max_streams;
+};
+
+/*******************************************************************************
+ * DEVICE EVENT MESSAGES
+ */
+#define VIRTIO_USB_EVT_DEV_CONNECTED 0
+#define VIRTIO_USB_EVT_DEV_DISCONNECTED 1
+#define VIRTIO_USB_EVT_DEV_SETUP 2
+#define VIRTIO_USB_EVT_DEV_RESET 3
+#define VIRTIO_USB_EVT_DEV_SUSPEND 4
+#define VIRTIO_USB_EVT_DEV_RESUME 5
+
+struct virtio_usb_dev_event {
+	__le32 code; /* VIRTIO_USB_EVT_DEV_XXX */
+	__u8 padding[12];
+};
+
+/* VIRTIO_USB_EVT_DEV_SETUP */
+struct virtio_usb_dev_setup_event {
+	__le32 code; /* VIRTIO_USB_EVT_DEV_SETUP */
+	__u8 setup[8]; /* setup packet contents */
+	__u8 padding[4];
+};
+
+/*******************************************************************************
+ * HOST/DEVICE DATA MESSAGES
+ */
+#define VIRTIO_USB_FLAG_SHORT_NOT_OK (1 << 0)
+#define VIRTIO_USB_FLAG_ISO_ASAP (1 << 1)
+#define VIRTIO_USB_FLAG_ZERO_PACKET (1 << 2)
+
+struct virtio_usb_request {
+	__le64 tag;
+	__le16 port; /* Port ID */
+	__le16 endpoint; /* Endpoint ID */
+	__le16 transfer_type; /* VIRTIO_USB_EP_XXX */
+	__le16 transfer_flags; /* VIRTIO_USB_FLAG_XXX */
+	union {
+		/* transfer_type = VIRTIO_USB_EP_CONTROL */
+		struct {
+			__u8 setup[8];
+		} control;
+		/* transfer_type = VIRTIO_USB_EP_INTERRUPT */
+		struct {
+			__le32 interval;
+		} interrupt;
+		/* transfer_type = VIRTIO_USB_EP_BULK */
+		struct {
+			__le32 stream_id;
+		} bulk;
+		/* transfer_type = VIRTIO_USB_EP_ISOCHRONOUS */
+		struct {
+			__le32 interval;
+			__le32 start_frame;
+			__le32 number_of_packets;
+			__le32 padding;
+		} iso;
+	};
+};
+
+struct virtio_usb_response {
+	__le32 status; /* VIRTIO_USB_S_XXX */
+	__le32 actual_length;
+	__le32 interval; /* type = VIRTIO_USB_EP_INTERRUPT/ISOCHRONOUS */
+	__le32 start_frame; /* type = VIRTIO_USB_EP_ISOCHRONOUS */
+};
+
+/*
+ * ISO request:
+ *     struct virtio_usb_request
+ *     struct virtio_usb_iso_packet [number_of_packets]
+ * ISO response:
+ *     struct virtio_usb_response
+ *     struct virtio_usb_iso_status [number_of_packets]
+ */
+struct virtio_usb_iso_packet {
+	__le32 offset;
+	__le32 length;
+};
+
+struct virtio_usb_iso_status {
+	__le32 status; /* VIRTIO_USB_S_XXX */
+	__le32 actual_length;
+};
+
+/*****************************************************************************
+ * ROLE COMMAND MESSAGES
+ */
+#define VIRTIO_USB_CMD_ROLE_GET 0
+/* If VIRTIO_USB_F_SWITCH_ROLE is negotiated */
+#define VIRTIO_USB_CMD_ROLE_SET 1
+
+struct virtio_usb_role_cmd_hdr {
+	__le32 code; /* VIRTIO_USB_CMD_ROLE_XXX */
+	__le32 port; /* Port ID */
+};
+
+/* VIRTIO_USB_CMD_ROLE_SET */
+struct virtio_usb_role_set {
+	struct virtio_usb_role_cmd_hdr hdr;
+	__le32 role; /* VIRTIO_USB_ROLE_XXX */
+};
+
+/* VIRTIO_USB_CMD_ROLE_GET */
+#define VIRTIO_USB_ROLE_HOST 0
+#define VIRTIO_USB_ROLE_DEVICE 1
+
+struct virtio_usb_role_info {
+	struct virtio_usb_cmd_status status;
+	__le32 role; /* VIRTIO_USB_ROLE_XXX */
+	__le32 supported_role; /* VIRTIO_USB_F_[HOST|DEVICE|SWITCH_ROLE] */
+};
+
+/*****************************************************************************
+ * ROLE EVENT MESSAGES
+ */
+#define VIRTIO_USB_EVT_ROLE_CHANGE 0
+
+struct virtio_usb_role_event {
+	__le32 code; /* VIRTIO_USB_EVT_ROLE_XXX */
+	__le32 port; /* Port ID */
+};
+
+#endif /* _UAPI_LINUX_VIRTIO_USB_H */
-- 
2.49.0

