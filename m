Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364412;
	b=frj5SB61DndslVegD0XEShBwZG2GzGH1GvdpswPZp05uzWsIdlKtpUl0QmebZRI9mv91
	 46iuAGlkIDrYrNPF7tbQBs1OBzHKYz3d2TW4cOI60OFW5UbjDNappmz5jinnfCSfgeCts
	 fmt9DfhiTCy9pUBo7P2NDf6zQ9O7HubeO1CKXIRKwNk/QVp5ruUS0QAu61n+KTKuSPzX4
	 upzvI/rUaPZ3eObEOGA7D0p/gARsqXPZGd7FJFSNNoCADblEHRloHt8PiGRlC48khMZuO
	 3Hg5B4xIBYv4Nf1QyO5xSZdNZpr8TrMziv5CGc/xsJBzoCKLELX8UdHdQtrXOKOHnBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364412;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=uiCcxroAjM0BOYOeepjOhQkoXWuNnxn13ZO6DliwggQ=;
	b=Y6u9RBmJserNEpEBhj2fMWpC8zdQqs4dHQPcCpf8ddyBdSuyzS3MN5EFOwzLhAoQ8Vlw
	 cwpjv5l2S/ww+EIQ35DB61r9PPoklcdplBt4ggegyt4uyLy0Zr6YI4bFIGj+vDepqkQs8
	 Wwi7EmNjnJ1ln4LUigiQNJM9rjd6y55ZJ/FZYVv/GjpcBEhd0DLwxse+YH/QfdZ4pZBvw
	 8sAuW7rPKenZSrhLn4nf6KIR1BlL6tpq0i/f5tYIAisdhfeGIX1nqTYsLvz3/TjwPLnlG
	 j0gqHWqniZg6zJwrIPTj/At1fKld5ap8qWeo3PpVmA8oXr7gv1n9Y8h/dogk/lGIkvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9ZxYVio;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E248E606A32F;
	Fri,  4 Dec 2026 06:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9ZxYVio
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796364411;
	b=JXT9gvNxRb2p6Eqjy7zeFGpUQXf7fJSnVwTX73OP8+Djryc/ksKslsZvcu26mOoHOjEz
	 h+3Dc+4gcX3uRrEEGxBD/uWKE0M7ClhK9bDELqO3QOhogHfowVMW/9ZDXHPsp6OMaB0Eb
	 xbIR37VqRsnX8kwiXYlBoZDQE4EXeST/W42R8/nON8flSpg5qEzFIrNhRG99XNNW4IsVC
	 RelVZvR2+4bmFCK9uEPnfOG93qqUAi6E9b44twpkP+cvf0EnpbJVwaKk0EMJ8OAbXVIta
	 NeFIwbdrIBMOK+TwSdzVwJn5xWjpIeIbqgxEq41TQo6ammQVzC+xR5MlcF9uyVt47lw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796364411;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=uiCcxroAjM0BOYOeepjOhQkoXWuNnxn13ZO6DliwggQ=;
	b=cu/XAJIX5BkFDxNm/wevKBa2SdyruMWaWCde5kk5npHAnBzhotW8CQPeiwxnF9syjYko
	 Cr420wypU210Xru+tQqvk1nlPJesmbGjVmm3tJcaOHgZmP2ewb+b0eYNcGWY2E6DNV9e4
	 t31nnaS8G9TvQfks1j0l8i7q6flcJrG2093lBuOYcpld7JvBYYTBuwLUrMl24V8j/vaze
	 DOoeiwR3r2hSu6azkmAwovSqXXzPPhOQeZK6s9PfQeGiwouXf2M1+Qq2jUmsgspx3CZRG
	 gg7f3CXUt4pCUIxWsHPOXJOS4hVVcFjNRlZam/hmt2o5tDEo+KF8Bt+v13j7wLBK7wg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5161A1F00935;
	Fri,  4 Dec 2026 06:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364411;
	bh=uiCcxroAjM0BOYOeepjOhQkoXWuNnxn13ZO6DliwggQ=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=Y9ZxYVionsLip+jATcTrTYdjUZQkdBWAH6fKGGDALbeWllI8GPOQQghHagETJG8cD
	 ugR50jks0P9UTp+1Qhi+KX5aKTfYrzwty65joSzZn0Fi3eUD3+fQcKYh3jAkeNOlBR
	 AI3fv5rWcKn5sD9aDkOkGkIiad3dGxsV4R9dwmTBsxm94SNXPWfvGPS+IXWiTWJZD6
	 AoDQCKsEkaTp3GiN8ynC7IUMiK5GY5XfG03GqqgcE/MYIGqTeUAREvELeArOEKx1hi
	 EoCazqt1vHSAPmOCVSgqB4Rn0c8s+082MOrnpX6xA+y75GS+R0ZIK72iOjKWHGnbGd
	 H2ekuP65zOZbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A769B4D934;
	Fri,  4 Dec 2026 06:06:49 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: Johannes Berg <johannes@sipsolutions.net>, 
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH wireless v3 0/2] wifi: rt2x00: fix TX queue flush and
 TX_STA_FIFO teardown
Date: Fri, 04 Dec 2026 14:06:47 +0800
Message-ID: <20261204060647.476-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796364407; l=1218;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=iGTfcTt70MnuRB6TiSsejqC0AG6+YmaE8WjQ6cOrDP8=;
 b=roJMjrJ2FqRY+DVGx/vUar7UifVYyVDz2ls5u4dtiUuM7e3rESEU9YKtG5XF83Wx1u+xGJ6ZA
 Zg1EBWt2wQYCetGuF8jKfmkeGR+PXRUG/eRwgaC+CMxRw5htde6FdwF
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

This v3 resends the v2 series cleanly via b4 web relay (v2 was
line-wrapped by Gmail and failed to apply on Patchwork); there are no
code changes from v2.

Per Stanislaw Gruszka's review on v1:
1. Patch 1/2 sets DEVICE_STATE_FLUSHING in rt2x00queue_flush_queues()
   so pending TX entries time out within 50 ms and drain cleanly during
   disable_radio() before work/timer cancellation.
2. Patch 2/2 guards TX_STA_FIFO URB resubmission on non-zero status and
   teardown in rt2800usb and kills anchored URBs after stopping work and
   timers in rt2x00usb_uninitialize().

The QEMU dummy_hcd + raw_gadget RT2872 test harness is available at:
  https://gist.github.com/1121984919/2193f0ccb5af3539e96d55e5d43728fb

Bin Luo (University of Electronic Science and Technology of China) (2):
  wifi: rt2x00: set DEVICE_STATE_FLUSHING in rt2x00queue_flush_queues()
  wifi: rt2x00: prevent TX_STA_FIFO URB resubmission on error and teardown

 drivers/net/wireless/ralink/rt2x00/rt2800usb.c   | 24 ++++++++++++++----------
 drivers/net/wireless/ralink/rt2x00/rt2x00queue.c |  4 ++++
 drivers/net/wireless/ralink/rt2x00/rt2x00usb.c   |  2 +-
 3 files changed, 19 insertions(+), 11 deletions(-)
-- 
2.43.0


