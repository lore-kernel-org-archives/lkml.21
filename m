Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618268;
	b=Elk3wfgcstjpEdRmM7Xa4CpP522cERUqPm7vk0WRr6CxpFm5RUh0rJEsZc3nD41Cvr12
	 E6rbbv8EBJ5gzmrAc0+yQJEmGhmjWjGr//vkLifyU4uaEf08PyMwlLZrIRXn+IISAS+Xq
	 1i9ra0XSZanhDqUIywT/mQFNesCSQj4r8EMyJimxi54CVxBgVb4tB8aZRr6/QqPu89Vfy
	 dZL34NZDmmf+YO2k/6Y3CLfFn4dFYrv55Lev0DZeq5Xu6NoAjw58H9VzTQ80eK/OYnBDO
	 kQwcYpe4RXdZ28N7HWtOk/bRpcO1VhgirPNk6lxr+VtK1pOFzWEg7z96Vhbt7W7hppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e6NLxj5vgW0CwiPQf+9XPm84pJhty4WlYBIn0VMPAaY=;
	b=dqVTjkIjh7RFVADWrSXb2TPN2wtj8Pe2YYPymZstaJvrgYbsht91dBbEFTF/yaFh9plG
	 1uMgV7eH3bWxmezOqgH6RYsSf4q5/CCt2HF28Je2T9zhG3PIgYY3Ltd0WlfQUdk16wHLd
	 XAXT2643YuEn7YwdaydjDxQXpfPQ19cZozqQxfPZtesKNIs0oK5HPuHCt5sDZbEedzy0+
	 JkNnN6YMwMtByqK7mNbtWuent2XtMSWV0e1yzS/bQuNItTsOaQkiFbi/LKNCZJjEErP6V
	 KCZCUteeK7GcKPclw3ZAVyUph//8ENDI45EptckoA11wAdVQ++Zw5dJTGDkiIMX/9PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=e2u8uxxx;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE64606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AE64606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=e2u8uxxx
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso1322346f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618265; x=1798223065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e6NLxj5vgW0CwiPQf+9XPm84pJhty4WlYBIn0VMPAaY=;
        b=e2u8uxxx+rtLmyJHNw6EGe1P05YMxJeQf3YpjOMpj/2PIWGHvwAu+73JIG5eGVxvt1
         dv625p6KUBjgUpaqfJLbtsybiMfH70fL40c/bRiu4z2LeQbbqQgkdNVFok7lclQGmUN4
         w3kTYHZVyXC4Ywd0m49lJX7mjYiMshIJ1X9iI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618265; x=1798223065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e6NLxj5vgW0CwiPQf+9XPm84pJhty4WlYBIn0VMPAaY=;
        b=mHqZ6/JcAZCk1Eucs+JJgk4tSt03FEoBNFR7F6CA9gTeazz8xaYgMeeyqq31IhH4iv
         F0yu0xyXI81S7j/gN6sJvsb+eF9WtI+jDuWhqAMUrSw+L4MV4FDQ/iBEs+m5bBXFqrj+
         bq99fwDa1kTVd7TcG/WbtblNx+ncVvvkQMSwSNvy7Fd7FiRShGSSJQ+dTymgeWHEOOAt
         l6CY8t2LcFJZAPe3YCUo9mzGjtNomsp6/pAjV4F6tJO6LIcsK7RZQcKYbO+xB6q96FsD
         bUsKEyX80Za7wQt3/5y4nQvyB7q/II6MKcBoAAig6XcnGa8RARSujOr7lIdO/Pzsn0I8
         y0aA==
X-Forwarded-Encrypted: i=1; AL+hErFzZQcV+rG2BXfA+ToYMCdXnD5CYI8eKefH5n2u/W8gKB66y/ZBxEF4IOtChWDb9Cdveb2Dx+Dhqeq7hkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN0f5/SNqlzndzcIcGwfmNI7M/99rrH7ffKj+GLk4dNixUqZl3
	M3sVQ4+19knct2q46cVHymCUw0Rzh+pXa8CrWMzPMpW66Qpxf326CHppc9+Cu2eC42g=
X-Gm-Gg: AZFdTZdA70y0JJ5/fBodSmZtZ2XyCI9llsU0Y/NOUyTjfwfbnloaKI+yo7XSUTOCxHX
	WXJI+BelxJ/nVboRHAdEBNu5vWNQpelc3//pB+6fimSbUfdxrhMZfdQO0eT5A2xHsf8P83aY9ZA
	nqhOCg2WUkyaM6InMU+q8Vrs/9iitrjwAe4nuQ60Dm0yC03hC9W8Njc+XU96uV9vd/aSURLvAMV
	ZRkmEYXLsVCa3Cgue3kwTxHRmiNilbN00zuGBDwvKDJu+3R01bFKbAAv5sbf2LQHJYA8ZN+txYp
	3GdGa0yJ1rxy1QNWV8vCOTsf5GataI9stVIKhIXP8K73d3vlQg+vSOypE3EKCioIcPaB1+rQpGK
	ulCTRqIW0nDOTEFiqd2Y3pNyjKM9Ce4FyLdvEwe4+9659Hre0y5UN5ZEfp+YDXc7iLbv1Nzn+xL
	Oa6yhcikihj68J3ghgCoLB/h4eut8kQWyuTCuw+xEIfYtisJvc7wRrpDCnqtt/Nx0m0DPv4Y6Ip
	V7ASNXIMaq8we77l9OyPA0U+ye9JdAVdsukSdJQ+g0kpUMSAy7na2wdm1pWnpv3rgT/DRVt90ER
	3wS2RdpZwQPvRP0ku9sZxZTfuZfD/ZP0aHuGw+Sx4xRDPcRtd6KCidl7XPSsKVAePRX74t+y9Ns
	z3AkVzZiyWeMzbWzlWz2PkGBicG11+CmW95diSNSYIXr0uGKz8EoarHasX66XGd20t6r+ZFZM/y
	XjEXF0FH4cfKYAkalmhZ6WYQWxNFSydcbFjPY6z95zs9I=
X-Received: by 2002:a05:600c:3f0b:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bd9e0efa5amr95607805e9.10.1797618265061;
        Fri, 18 Dec 2026 10:24:25 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:24 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 0/5] usb: dwc2: gadget: descriptor DMA fixes for BNA
Date: Fri, 18 Dec 2026 20:24:16 +0200
Message-ID: <20261218182422.49650-1-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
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

On a Sophgo SG2002 (DWC_otg 4.20a) running as a composite gadget with
descriptor DMA, a BNA on an isochronous OUT endpoint (UAC1) never
recovers. The core holds the packet that met the BNA and raises BNA
again and again. The Rx FIFO that all OUT endpoints share stays
blocked, so EP0 and bulk OUT stall until the host resets the port.

Patches 1-3 are small fixes that patch 4 relies on. Patch 4 restarts the
endpoint after a BNA. It drops the packets the core holds and builds the
chain again. Patch 5 does the same drain when the endpoint is disabled.

Mainline turns gadget DMA off on these SoCs, so to try the series there:

  --- a/drivers/usb/dwc2/params.c
  +++ b/drivers/usb/dwc2/params.c
  @@ static void dwc2_set_cv1800_params(struct dwc2_hsotg *hsotg)
   	p->host_dma = false;
  -	p->g_dma = false;
  -	p->g_dma_desc = false;

I tested exactly that on the SG2002: drivers/usb/dwc2 from usb-next at
9357829ac604 with this series, the change above and test hooks that hold
interrupts off or hold back the function's requests, in a 7.4-rc5
kernel. UAC1 playback ran from the host throughout. The series applies
unchanged to today's usb-next; the dwc2 commits since then do not touch
the isochronous OUT paths.

- 100 rounds of holding back every request (empty queue), 200 interrupt
  holds of 3 to 40 ms and 5 holds of 3 s. The stream came back at about
  1009 completions/s after each. The host sent TEST UNIT READY and
  GET_STATUS on EP0 throughout: 79787 and 47739, none failed, slowest
  57 ms and 40 ms. 179 of the restarts came from the OUT token handler,
  after a BNA seen with the endpoint still enabled.
- 30 stream closes, 3 USB resets and 5 gadget unbinds while the endpoint
  was stopped, and 15 unbinds with the restart's drain skipped, so that
  ep_disable found the packet held and drained it. The gadget came back
  each time.
- 50 interrupt holds with the drain limited to 1 us: the drain hit the
  limit 79 times, and the stream came back each time.
In all, 1206 BNAs, 1061 restarts and 1113 drains. No drain took more
than one packet or 46 us, and the core always wrote the packet it took.

Chen-Yu tested v2 on a Milk-V Duo 256M and plans to run this version
there in late January.

Known limits:
- Only tested on one core. A completion that disables its own endpoint
  during the restart's giveback is not handled.
- The drain cannot see a packet the core has fetched descriptor 0 for
  but not yet written back. If that happens just as the drain ends, the
  write-back can land on the rebuilt chain, or at ep_disable the packet
  stays held. I never saw it on the board.
- A BNA seen while the endpoint still reads enabled is left to the next
  BNA or OUT token interrupt.
- Patch 4 no longer flushes the Rx FIFO at a BNA. It relies on the core
  writing a held packet to descriptor 0 while the endpoint is disabled,
  as the SG2002 does. I have no other core to check this on.

Changes in v5, after Thinh's review and Sashiko's review of v4 [1]:
- Patch 1 of v4 split into patches 1-5; changelogs trimmed.
- Patch 2 of v4 (bulk and interrupt IN restart) left out. It works
  around descriptors the core reads before the CPU's stores land, and
  that needs its own look.
- Isochronous OUT: the packets held at a BNA are dropped, not delivered
  to the first request. That removes the held-packet wait, the second
  chain build, the stopped/masked state, the drain retry and
  disable_count, where most of Sashiko's findings were.
- The drain uses a ktime deadline and read_poll_timeout_atomic(), and
  wmb() orders the DOEPDMA write before descriptor 0 is made ready.
- ep_disable drains an active endpoint that is not enabled, not on a
  software flag.
- OUT token handler: check EPENA before restarting.

[1] v4: https://lore.kernel.org/r/20261205130225.341741-1-vadim@yuzi.co

An AI coding assistant (Claude) was used for debugging and for drafting
the code and the changelogs. The tests ran on real hardware, and I have
reviewed the patches.

Vadim Yuzifovich (5):
  usb: dwc2: gadget: write isochronous descriptor status in one store
  usb: dwc2: gadget: skip per-frame completion on EPDISBLD for DDMA isoc
    OUT
  usb: dwc2: gadget: mark completed isoc OUT descriptors host busy
  usb: dwc2: gadget: restart descriptor DMA isoc OUT endpoints after BNA
  usb: dwc2: gadget: drain a disabled isoc OUT endpoint on ep_disable

 drivers/usb/dwc2/core.h   |   6 +
 drivers/usb/dwc2/gadget.c | 235 ++++++++++++++++++++++++++++++++++----
 2 files changed, 218 insertions(+), 23 deletions(-)


base-commit: e6fe05cfad675ef3c025519e6e5981f7273c6afe
-- 
2.56.1.windows.1

