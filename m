Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919431;
	b=DvBArMaDZixaOXxPrZ5rqSYCUyJm4mXN6neGLMiP6+yQPBKO5MuTH32frYH6NKBDPlUl
	 6ASln6dEg5cgoJ8qexSXnn270UmS/BoGKMM9jH6vbBp2819n7ZFs3+HTESGXp7X+SWfY1
	 Kc/vuk7ocl5TcOU4BKuMAh5ehmwRrTdfoQgKc42ObCokgzkZvLmoovlvtEMYzbDhb7sUf
	 X+fZ9lofgsOJBsipwmNqQIe6PTRNuLuLSQSUPXvGZQiiDVHO5Z8Pod7w3arL21TIXntGu
	 dgwLvuIRL5L2bRU7URKAuwEp/z4rhimqs0wvGqTxnea1DLCCoUuhTy3J/OZrFW8vptQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rrN8wj+2pQtG1DX7ETXgBm23EQfzqZ3DqZVsNZPXv+s=;
	b=gPL2cAGTZWCORC1QuycpsJDLQ2gtDGPkGnO1i1G3FCCqnEw0wwnkfuvRogu1dNfvHmZW
	 fKMlGu7jGXHj7AJQuQS+0qbCpY0GxIMxJrWAnGqz7D2mekATk3Saf+qKNTuNFOvXO2i0J
	 iW4d3BD3W8xxXgDVDFoge51hij0I6A1F27BSx3qPOe4p766rYp9BQvRyCFNdCgw5orTEC
	 5Td+UuKDk/T2RNj3EYFN4PEtdfhxwxTuhS/wMNmLrltbogg+kHeVieS1+TeepkPM5HWGC
	 JIOV6i/KrVApLaNhg61ODyYPn1Dwl0rgNA3vD4IMgIdn5Jg+59nHgZ5GRsPNugtbsUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b="Pi0Bj7/R";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696A7606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696A7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Pi0Bj7/R
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1505007f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919430; x=1797524230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rrN8wj+2pQtG1DX7ETXgBm23EQfzqZ3DqZVsNZPXv+s=;
        b=Pi0Bj7/RhAlO3m+SVvvt0POMcfMCDVt5OrTDtchZ0ZlE7GHw/VF9ekfcGKy+bE05zM
         Sg9A7XHDk/2BHtQ7Q3HqTyPn3WZvi4+ZMZnCeGdWQ0/sb3Mk+Wux6fotFnO18QykgSFM
         xrlgtGqLYVm0SwpzToaViedSg9G6Pcu/yFgdg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919430; x=1797524230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrN8wj+2pQtG1DX7ETXgBm23EQfzqZ3DqZVsNZPXv+s=;
        b=ck0VE87pAUr7zlJMLb5Ji4ZZSjcK912+KD7OqqENjkVtwWZrxAM0y1cMYV+5wNmTvX
         raPUcXt/ZGJeRzUWc2q5fN/pAPT9+sGvtNjEKS4pxAQoHOSAd+CzKsnoXozgJChiwC/q
         z1GiivDK8IujJMRuir6Njm9EApSsrtlHYQ7lfz/stTcvbuo6J4rzR4QhIgJm24lzXGyR
         fRaputOZBKY3ydfub275d0xINKn6lr2Fm92Rmq9OhqTbl2m1jYOlJ6EGicxT3tK1HaMX
         jxni1tfribFW58LwmI9KvqCOihVy09W91vWMogIAenWqa1H3GQRFshfYwAxdxMwLgW1M
         Bl2w==
X-Forwarded-Encrypted: i=1; AL+hErGcAy21hpjwefQXq1eevYKek1Ou5pJGxU0RtNGO6l6dhyA2pIGa1lG9rBm8fARV2Mxc5PDu6+b/gNOXMTY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyL5njPVv7OGeHQJq9YoLbqgIArc6wdDJbV9QW8EUcugBeNTyl
	Z9ZggMWsA/hTYBtWXHW/jYiFpZKBN8iwejH9/ytSzZpJFjIixx/puntnUgf40OdxcpY=
X-Gm-Gg: AZFdTZdkLgkCaua3Vtm79vuJowlduu0NfuodrssWG/YKecuf0+kEMz/9wL1I1KPm4lh
	c+42S2fyI1NZnFKGLby+YyLaZ84cVXHn/U6dKGY5JVhJ9yuT4DzryfqcUQbiiubSs1ChKpiNUOm
	H1px9J3yPEyQa3xcOD48if0Ewl3R7/ydBH535d9NeErGCgrf5lReTmXbVK2CeLdPi6uCPg+WQSB
	3ncQK106F4ITSopn4Y7WF4RWgVjLX4wOfFiQwdZ/PkYYbPfOp3hh431x1IrkVx8Q5LwXSsWM2uB
	IpCI3NzuXDjxGfGjKpCmg0v8H4yTO85Rf6ALrJKVPfpnnoAgX7lS4rxMwM39C4M16qRKc12+MNQ
	jztjZqOi8Wg4DlkCIiBn37tq3NSYbfemLSMfQJDXduMpKb56D88daWMlzHwoJ+NKojrPPqWGps6
	mTmW9F0R/6BjBxfq4x7qn7eUE6DuHUzPXqnq+gTYWkajcE2Bi4zC/2K0snYJfJfC+D9aUPOOEfJ
	dh3LC9QMuBtmIlV6h484XJ+8EQ5W4g7XJDZ/2QemX+Z/RHVDraQk/mLMSY2DpzN4sH2TQiJTiKm
	82SMtDupvmCWzsbBJq5cbMXNabb/kmStItdMGOxUdqxRVsz4gWcWouhJ0j3GYw==
X-Received: by 2002:a05:6000:1848:b0:48f:d7cd:a5ac with SMTP id ffacd0b85a97d-4e03b2afd2amr13352013f8f.0.1796919429810;
        Thu, 10 Dec 2026 08:17:09 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338ef7sm14956785f8f.57.2026.12.10.08.17.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:17:09 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srini@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] soc: qcom: apr: zero-initialize the response for packets without payload
Date: Thu, 10 Dec 2026 17:17:06 +0100
Message-ID: <20261210161708.642444-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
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

From: Riccardo Mereu <r.mereu@arduino.cc>

Since packets that are exactly as large as their header are accepted,
apr_do_rx_callback() and gpr_do_rx_callback() pass such packets to the
service callback with resp.payload never assigned: it is only set when
there is a payload. resp is on the stack, so the callback gets an
uninitialized pointer.

Zero-initialize resp, so the callbacks get a NULL payload for these
packets.

Fixes: 4fca1bf7c924 ("soc: qcom: apr: accept packets without payload")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-243398@kernel.org/
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
Sashiko pointed this out on v1 of "soc: qcom: apr: accept packets
without payload", but v1 was applied (4fca1bf7c924 in drivers-for-7.5)
before I sent a v2, so this is a follow-up on top of it.

 drivers/soc/qcom/apr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
index aba7321c61b6..81328ca0d42c 100644
--- a/drivers/soc/qcom/apr.c
+++ b/drivers/soc/qcom/apr.c
@@ -200,7 +200,7 @@ static int apr_do_rx_callback(struct packet_router *apr, struct apr_rx_buf *abuf
 	struct pkt_router_svc *svc;
 	struct apr_device *adev;
 	struct apr_driver *adrv = NULL;
-	struct apr_resp_pkt resp;
+	struct apr_resp_pkt resp = {};
 	struct apr_hdr *hdr;
 	unsigned long flags;
 	void *buf = abuf->buf;
@@ -271,7 +271,7 @@ static int gpr_do_rx_callback(struct packet_router *gpr, struct apr_rx_buf *abuf
 {
 	uint16_t hdr_size, ver;
 	struct pkt_router_svc *svc = NULL;
-	struct gpr_resp_pkt resp;
+	struct gpr_resp_pkt resp = {};
 	struct gpr_hdr *hdr;
 	unsigned long flags;
 	void *buf = abuf->buf;

base-commit: 103bd40a947d14ecf43e248d5538829fbccf7fbc
prerequisite-patch-id: 0000000000000000000000000000000000000000
-- 
2.56.1

