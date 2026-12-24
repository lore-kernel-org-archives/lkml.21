Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=167.104.49.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156265;
	b=usV3PuyQmKoumb+OhP3QXzFbLv00zjwQ8v2eDdb8WYFOA0GGEtp/lc1XqHFqd9kxu/Ql
	 sXeyHZK94j+BW50m5z7em/E7h8ghVQovVqXSZdpLfQy3XMPnRq/l9yNT6CQg0ATrxK+wG
	 PIVt/KY1MMoVlAb2bfOhuU8rzgv+h/TsN3C1d6Rdgh/TLNFmwMdu/I+IfoWYtZKU3qUY7
	 Aiy7HLae5bwvefEZ4Ier4fZpTHKvPUllTapMisJs0FEgKQOma+ORpmrzVLKBJ88E4r7cu
	 /0eAYopxcg9FXhS1U1xmuD+k+yak+SE2Q/2ToRrpJNymdKDbcIyCNnkqqSzNkXpFCRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156265;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=oui13mMGdllmj6hbO3Ow97P8yvf3NuKn7tlLY6lYl2s=;
	b=26hlpK4OtD+PXKiUVyUcdxh9RDsonFU+ItoICu13LjOMYann6lCNy2f7c+iY+/Gxc4SR
	 15vcEw+i7HCOeDctBADrcPol9Xkk5AXufdunoYIe27AA/ArIFaUWIq3OheB/oCZeSMvUp
	 hAfKOo0cWA6s7dNg+qigKLZKmdY1ixwVjbEcunRJmbjt3u/99/FWkZLyy4Cw9JWsg/1rJ
	 di4Ss9j6eayigxn8x0z6H3TZ/Udpj4xmfLcKnpCNWPjobVg8E/mJI7kzmXwMUxBq0dIt8
	 FZN9s/QOsBmXg7W96lRqR3qhlf1brHZfOAnkqnkP7deOIM05T9wCGb5iEG6FEaVW4AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kmn.io;
	spf=pass smtp.mailfrom=kmn.io;
	dkim=pass header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail1 header.b=KOoKPh+M;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=v0XMxHS1;
	arc=none smtp.remote-ip=167.104.49.244
Received: from sendmail-10.purelymail.com (sendmail-10.purelymail.com [167.104.49.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BD5606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kmn.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kmn.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail1 header.b=KOoKPh+M;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=v0XMxHS1
DKIM-Signature: a=rsa-sha256; b=KOoKPh+MoYLKcDPeopx+VzaMiSADNorlLJcXEoLz42qWHN3hncGHBKS3HltI6lmAUgTqcIVHMWniwp6/I3laLUTRn9RqT3R2lDb+v54UOxI8M1npGYnOcO7SkmY3TN11jLtD8gGMtEWQo497tz/O88oeDZydMpRpOwjH579H84pVf/AsRTHb0G5irANc9pBBlZB5sUgbASrFkgy2Mjl5cgHqSxCerxz8SuDTG4MQlz/pG8vvSqxVrf4Q+vJbQ5Q6KwTrLZR/xAVQ85PgVBrluDo+1GvjGTQ6Y8ieDkEqzWmBNt4aQWqYM/a80TagrFhhBJvLY1Z1gHsE6sCcQtWzXg==; s=purelymail1; d=kmn.io; v=1; bh=MA/7x8QEjedtxWzjEF+jrFjoNPxdJ2P7NItbc1ZrEqY=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=v0XMxHS11oQEkNB4bGnU5z9JEm4OFoYjgFtk2rThb9ttw91rMz8GR/Fmnauh9XJeP8L2BnlLy1PMnUJx+W1hcpGmEdfxVNGaBPynHFB+h53hxEnYmfXk4K04z+YlSTdTlpjW99c55mXKyFWDES59ytxGMMnxH+1d6IzYjnYyiifqhr4Kh9mpqJcSFjEViIphdEmd38jy1HLoWx/p1KYXBfkkL2lCncR3pjKQReWUlcxR3fjQE66IWJ02IudUWJeLUKb5vhDchyxcRC3MMoVPW0YeZYgEbhWkEUVU9qxPcKhJFNwauM8mRSlXmblQfAEiS4y1iqS4+u3W7J3sqcxeHw==; s=purelymail1; d=purelymail.com; v=1; bh=MA/7x8QEjedtxWzjEF+jrFjoNPxdJ2P7NItbc1ZrEqY=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: linux-kernel@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1289957992;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 24 Dec 2026 23:50:50 +0000 (UTC)
From: Alexander Kamanin <alex@kmn.io>
To: mika.kahola@intel.com
Cc: jani.nikula@linux.intel.com,
	ville.syrjala@linux.intel.com,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/i915/dsi: Allow 5 ms for link readiness
Date: Fri, 25 Dec 2026 08:50:44 +0900
Message-ID: <20261224235044.3630941-1-alex@kmn.io>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218121943.3767135-1-mika.kahola@intel.com>
References: <20261218121943.3767135-1-mika.kahola@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

On Fri, 18 Dec 2026, Mika Kahola <mika.kahola@intel.com> wrote:
> Some DSI panels take longer than 2.5 ms to assert LINK_READY.
> Increase the wait timeout to 5 ms to accommodate them.

Hi Mika, Jani, Ville,

I have the same laptop model as in work items 17407 and 17750 (CHUWI
MiniBook X, Intel U300, BIOS ZW.RP11D.26060101.009). On this machine
2500 us is too short for the panel's own 50 Hz mode. I also have some
numbers that may help with the escape clock question Ville raised on v1.

With the stock driver at 50 Hz, the picture is corrupted after a cold boot
or a reboot. Closing and opening the lid (suspend and resume) brings a
clean picture back.

I timed the LINK_READY wait with kprobes on a stock CachyOS 7.3.6 kernel.
Each interval is the last read with the bit clear and the first read with
it set, combined over all runs:

  mode (pixel clock)       path            enables  timeouts  ready after
  50 Hz VBT (138267 kHz)   screen off/on   16       6         2646-2840 us
  60 Hz VBT (165920 kHz)   screen off/on   15       0         2232-2260 us
  60 Hz VBT (165920 kHz)   S3 resume       5        0         78-151 us

50 Hz is the mode in the machine's own VBT. The 60 Hz VBT is my local
override with only the pixel clock changed. An earlier instrumented build
gave 2702-2708 us over 30 panel enables. The 50 Hz enables that passed did
so only because the last poll happened to land late enough.

The link is 24 bpp over 4 lanes. As I read gen11_dsi_program_esc_clk_div(),
the ADL-P path picks M =3D 56 for both modes, so the escape clock is
14.81 MHz at 50 Hz and 17.78 MHz at 60 Hz. 40000 escape clocks are then
2700 us and 2250 us, which matches both measurements.

So the escape clock seems to run at the programmed rate, and the link
seems to need a fixed 40000 escape clocks. That would be 2 * T_INIT_MASTER
if the VBT asks for 20000 (1 ms at 20 MHz). This part is a guess: I have
not read that value from the VBT yet, and I do not have access to Bspec.
If the rule is 2 * T_INIT + 500 us, it gives 2500 us at 20 MHz, but about
3200 us on this machine. 5 ms covers that.

The probes load too late to time the first enable at boot. The link is
ready much sooner after S3 resume, which fits the lid workaround, but I do
not know why.

I have not tested this exact patch. Earlier I ran a downstream CachyOS
i915 module with this wait raised to 5000 us, at the stock 50 Hz: one
reboot and one S3 cycle, both with a clean picture.

I used Claude Code (Anthropic) to go through the driver code and do the
arithmetic. The laptop and the measurements are mine.

Thanks,
Alexander
