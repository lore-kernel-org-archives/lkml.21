Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643977;
	b=jVlfeayi6jz09JANnTVFLqElv8bCWRGA9zOfcv9saCMZ3VS36Zjd74gUU3M8tGmCd2jL
	 o+qRxoUdtXgNkYD7OMZiYjGH0JDKByjgsyaWqmgv0dIIjMg6EfNSRXvFDkf+zQHIJX8+/
	 SkyH1pquTk9z2SZOkce5m1yPGidgvY03GrJ4YXENucPRtsmAt5w4wioSc0BS4sEua3q8N
	 VidAzLj9jj2DUXmTlXczpSlqEqJXpTiZZ0BGncmYsa/V/E8sL2rayR2REYi9G3gB5CUva
	 vjjus//+H0oMsqeVMMlb1K6Q/HVzlc4BwJL8MmoMDI99dD2tRWZLHy8dgLWwbNQt56Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+XUd63MM4D/Uu7WO/TtppgNHgfGgjzDeVtSjkivRdoo=;
	b=UucLdnFNNw+rEEU7sxYfXYiIWxFdyt8sjgcsM68aEKVwbpoqC8nEObBgm6J+nozAWfCr
	 A9LuQZxSqqwn+broQI59KmcLljbiluH7JzMN2U1rg/CCMGnb1hunJX6jJeoEHMmyvgHRb
	 R/DLoDmdev7CvLV2VpvjIU4MGhmPZWESeGQIeqkR+1UK75102OnXmCJOw3G8aO4TXKdbB
	 VwfSczabMZxhMjcKQzy1u1yM10u+ligUrnbIe0Yg9PQVbWFG1hjUr8/ZLwn3KYGJ5T5kG
	 hIvaNsPeF3XXjiT2zKWm1OPkvxxXX94Hir8IcICIpNbkU8BYvH1KpmvHXnbSkCcwGGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVgzux2V;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F63606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F63606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVgzux2V
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so47954835e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643975; x=1799248775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+XUd63MM4D/Uu7WO/TtppgNHgfGgjzDeVtSjkivRdoo=;
        b=wVgzux2VcOxgSLtQTtjp4KYR4du8HcWtWEYjr8SbDKnLo5TJ0020C1YVmXMGpu0xF3
         8JiOE4VGg4v6EAWH2KNdtZj+n0Zy1wwMtz8wtOfCgpt8OyBmRrvTp+99MY6jXuKNEYVV
         PDQQGEfEdkXxMBuCvUwpmB6WAZQXwVv34xlAnHQJ4/OktamDaZXElT1FlRKE/AU6snwp
         waxu72bvfKjBIIliRcroNkUp4C/N+7xqg2FLeXHBgLRI1aAhThAflLiAdS47kGyw+a6p
         7jNQS4OipvhGaKvcQXzTfIj/fzETnEVVkRRYB11gv36z0aSRI2wmkXf3xUK667LbeQMS
         chHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643975; x=1799248775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+XUd63MM4D/Uu7WO/TtppgNHgfGgjzDeVtSjkivRdoo=;
        b=KuBDBujvgqd+VSNUpbnR0lj8LGbKYWkd5KT3463HrvLQhS2ETDU4YUW4qgLCx76arD
         slq2ZM8UgJ/ZNA4TqSLwnqOz4SRI+gGpyDDkDWwCbE+cZute1s5EPiZVrtBRtQejkZcK
         28zYwGp16TkJXh8u13AcCXOzu4q/W05W8DzHH/LCOSrll5r9jy7sp1F1lLeI22ohFHEz
         ZcXky/zJ5q+5yhBZ+I2l55Riv6uCFP0BbLY8C85U8Tr4+3qU7wfqcRqtVxVunlL9qMdc
         x5AA+6fDSSl85uZLDC8XxEkJGOnuCZxuBRqAJ6sSF2yE2vXX1A8zda4WWNJRFIoztp6T
         r2+w==
X-Gm-Message-State: AB4q+uHEzGqhglZcekwIE4yLHvRUVmq74FScxsczeWXdjeIEjsymypKk
	F5Ax2/jca0451JkwG7mfDbAPBRROmW+sfzqJvADy4GXcKodFgJSWyczl
X-Gm-Gg: AZFdTZcut/mVOD6fERgECVh3awNSGTFxj+cbuKZnXp8x++SDXT9ttso3Breg3rTGubG
	Da4vETJHyKguMx2OaX1+l1BSnQ2cUuIc9bfg/2zw/sM4xmLkMJylvcf1tCfROoapMqvaYb9Ir/E
	T55crOAz+hqP1hxKozEamhzf116I4sjtm3b+ht1/N/M1YkXhLzSv8oUF50DYgsmFZzpvIdBdke9
	QcBf0vdkji0vGJWDcQuhLGuFYs3vt1F14wbotSKEjEttWLE8d+tSkNY6Pcd8Ky2TEeK3JF6c+sF
	jMVSt7qGVQKvD9rLAuJjAyOgbfDUNvDew42GTABwu4j22vMBdfVsO+AzjtV0nmsuKCiUM1KSo1O
	zgNZTI8S7nGBWiutb4mntyhThxExwMI1zbwVb3Go4H0tJKPE++oSmECDoP9aHoYQovb+t0a8Nk5
	JvxcmAQaixy5Hx2RD35PH8VqPA5qgDueWC/oVwhtkxfDhLNnVOdxeNh0vhiZLUIr6X1z+uOEk8B
	Tv6Ni5T4MOU6YRCwExebxx7GojkrHoN+JM+BfBp4tLoFOv8gPR/61aXcih/WtLE3X3E3qL3Sx5h
	t6nwI4WsPywcDuuRxM8e3YNhsWfT2Pj9bF7mOXHkK+Lhjx649fzvHkhMjbZTp2J2CWrGFstEFCX
	xn3etUEBd2lq2Lrd048F2PfPkybMuYuz4behz
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdcf891a69mr403832995e9.9.1798643975370;
        Wed, 30 Dec 2026 07:19:35 -0800 (PST)
Received: from JakeStone ([72.251.215.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm727553375e9.1.2026.12.30.07.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:19:35 -0800 (PST)
From: Amit Bashan <bsnmyt594@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Philipp Weber <kernel@phwe.de>,
	Amit Bashan <bsnmyt594@gmail.com>
Subject: [PATCH 2/2] samples: qmi: Make room for the longest data response
Date: Wed, 30 Dec 2026 17:19:03 +0200
Message-ID: <20261230151903.464729-3-bsnmyt594@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230151903.464729-1-bsnmyt594@gmail.com>
References: <20261230151903.464729-1-bsnmyt594@gmail.com>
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

The sample creates its handle with TEST_DATA_REQ_MAX_MSG_LEN_V01 as
the size of the receive buffer. That is 8456, the length of the longest
data request, a message that goes out. The QMI messages that come in on
this handle are responses, and a data response has the two elements of
the request, the data and a name, and a result in addition, which takes
7 bytes: it can be 8463 bytes long.

qmi_handle_init() adds room for the QMI header, so the buffer has 8463
bytes for a message of up to 8470. kernel_recvmsg() stores what fits,
and a response whose data and service name together are longer than
8440 bytes loses up to 7 bytes at its end. If the sender wrote the
elements in the order of the table, what is lost is the end of the
service name, the last element. qmi_decode_message() does not check its
reads against the length it is given and takes the missing bytes from
behind the receive buffer. data_write() compares the data only and
does not notice.

With 4 KiB pages a buffer of that size comes from the page allocator as
a block of four pages, and the bytes behind the 8463 are part of that
block, so nothing of another object is read. With 16 or 64 KiB pages
the buffer is a 16 KiB slab object, and the same holds. The access is
out of bounds all the same. Generic KASAN reports it:

  BUG: KASAN: slab-out-of-bounds in qmi_decode_basic_elem+0xfa/0x290
  Read of size 1 at addr ... by task kunit_try_catch/...

The tag-based KASAN modes work in 16-byte granules, and the buffer ends
one byte before a granule does; by the code they would report the read
too, unless only one byte is missing. KFENCE cannot report it: with
4 KiB pages it does not take an allocation of this size, and with
larger pages the bytes that are read lie in the buffer's own page.

Give the handle the length of the longest data response instead. By the
tables no other message of the sample is longer. The request's length
stays where it is used for sending.

Tested with a KUnit test that includes the sample's source without
letting the module initialise, and with the sample's calls of
qmi_handle_init() redirected to a function of the test that notes the
size and returns an error. The test runs the sample's probe function as
far as its qmi_handle_init() call, makes a handle of the noted size
with the real qmi_handle_init(), puts the longest data response into
the handle's receive buffer, cut to the buffer's size as
kernel_recvmsg() does, and decodes it from there as
qmi_handle_message() does. Without this change it gives the KASAN
report above on UML, and only the first 248 bytes of the decoded name
are the ones sent; with it there is no report and the decoded response
equals the one sent. On x86_64 in QEMU with KFENCE instead of KASAN,
the read is not reported without this change, and the decoded name is
wrong in the same way. The sample's object was compiled for a module
build with W=1, for arm64 (defconfig) and arm (qcom_defconfig) with the
sample enabled, and for x86_64 and i386 with its dependency on
ARCH_QCOM widened to COMPILE_TEST for the check only. The module was
not linked. The sample itself was not run: no hardware with a QMI test
service was available.

The short buffer was found with the help of an AI assistant
(Anthropic's Claude): a program written by Claude Opus 5.6 compared the
receive buffer of each QMI handle in mainline that decodes messages
with the longest message in its tables. Claude Mythos 5.2 wrote this
patch, its description and the test, and Claude Opus 5.6 reviewed
them.

Fixes: 842891be96bd ("samples: Introduce Qualcomm QMI sample client")
Signed-off-by: Amit Bashan <bsnmyt594@gmail.com>
---
The decoder patch at [1] makes qmi_decode_message() refuse a response
that the buffer has cut inside the service name. With [1] and without
this patch, data_write() then gets the decoder's error for a response
that it accepts today. [1] names this buffer in its description; this
is the fix for it. The two can be applied in either order.

The test is not posted, because the problem was found with AI
assistance (Documentation/process/security-bugs.rst); the maintainers
can have it. The test ran on x86_64 only (UML and QEMU), so with 4 KiB
pages; for arm64 and arm the sample was compiled, not run. sparse and
the tag-based KASAN modes were not run.

[1] https://lore.kernel.org/r/20261230125328.142311-1-bsnmyt594@gmail.com/

 samples/qmi/qmi_sample_client.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/samples/qmi/qmi_sample_client.c b/samples/qmi/qmi_sample_client.c
index 94173b82ae31b..988da5c00154b 100644
--- a/samples/qmi/qmi_sample_client.c
+++ b/samples/qmi/qmi_sample_client.c
@@ -36,6 +36,7 @@
 
 #define TEST_PING_REQ_MAX_MSG_LEN_V01	266
 #define TEST_DATA_REQ_MAX_MSG_LEN_V01	8456
+#define TEST_DATA_RESP_MAX_MSG_LEN_V01	8463
 
 struct test_name_type_v01 {
 	u32 name_len;
@@ -461,7 +462,7 @@ static int qmi_sample_probe(struct platform_device *pdev)
 	if (!sample)
 		return -ENOMEM;
 
-	ret = qmi_handle_init(&sample->qmi, TEST_DATA_REQ_MAX_MSG_LEN_V01,
+	ret = qmi_handle_init(&sample->qmi, TEST_DATA_RESP_MAX_MSG_LEN_V01,
 			      NULL,
 			      qmi_sample_handlers);
 	if (ret < 0)
-- 
2.53.0

