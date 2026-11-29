Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795959620;
	b=ptCjEM/vn6AOEAhyZtMqqAOjEKynmJ6Oxa5BGE+pk3nGzYlQdXP0CbH2xd4KtMXNBNHf
	 HhDcp7xAnsLMG9P79L3lJv4xQ7F7x3hUZkGwgPTdPdfTzxR4l7vWPc09R/yGBpjT39deY
	 Vx2bCoLn1VkN9q5IIit7YYrMjHxxoANfQQAk90tTuWkDA/7I0BenESZ6i9ChxVFhJC6Wp
	 lc/6fAM5QtAyhpEr7dmGiS6/x4Lm8+jtEpRHSKtmUN09WZ/V6hbib1L5KJy0p8oOdbjDm
	 WIWgmbYD+SZXViJpzvIlYojAXIoIMOoSA/eKeWIdQBvoPRYZASdPdWZ5MTB3EWRP8Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SRj9BOqAYCnF9kXcUZnA7Bhyn3OpCEdB26PQEftZvVM=;
	b=BvbQR1zoTZ+NivhzD0Orq36i/8ghSWuuBqIxqQ3MM+CLqOiyp4McLQtJF0lNvfYWEz2i
	 WDXAg74DAxHmtrW4VaglRrlQ6gWuPDcn3qTa0OKw1PzQ0GsQ+lQPofo9djLpMHVmiBDkR
	 KFHrZHUwkBWIMiFk7MnX6Xxiy8oGmF97sTnlM4mlyjtQuRaKOY9yBVnpk7GhDKpSyas/X
	 Q9BGWEwHiZoTMnT7Nf3I9NexJRXoJodx4N0pWQq6tnPPMdOa/TjM/mPFkCe71cjplKqG8
	 scopij4az7VTeS6itDVEmok+6MzQjHAFvv2kculVJSaCw+CemQHk/bQrZZhtTVPKAMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irRxOVhB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CBBE606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CBBE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irRxOVhB
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b51871c5c4so64647517b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:40:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795959618; cv=none;
        d=google.com; s=arc-20260327;
        b=cqRlHItLbQa9cMfcFHy5axiluvXBEgfio+O9fejR/gh9oOU+1MIdnkMIAEyYBqVULC
         nxIknlay1sX0roOFzwS1I9zm5iUNBMe4dLBHY8nRRp6dWjTaPRd+qvJv1YQ6IRaHv+Y3
         h2UdL5FdsBtP2PYvPzLPzk17dNe+z6c2pl2gxYuGtMJJxAv3aubGFzuh5nkz/7v6QGbZ
         5g6S01TEO1OB8Y3eNsai60jdF/urHp+LorU/H8eKYgf9E92gJC6YY0exUOoICM53ssa7
         qZ8HYveow7Hu5Rz1hspmb/RDaz2EuELhUmYdgCcpwWiwIL7/DgVSe5/APV3l35Uaevpq
         D9qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SRj9BOqAYCnF9kXcUZnA7Bhyn3OpCEdB26PQEftZvVM=;
        fh=N2JxutHEuduaz261CHk+5oKgk5NjyQdQi0vOmXkVdVM=;
        b=FiMLJaRpYrehS+NlwnSmr94GL2E69sR0Qe8dRbgQR/YhcESdwgqSY72o4JXlUClj9A
         uM7FRGyL00365KCvcpK74MdyUIvxgAmYqfKlVNCLDvizQFyw0qc21b2eHRePE1F+vciq
         ltCLiGvKmQRvS+eM2qX/ygAWCmg8L7D0cDMIcbXa5twpDzppYbJ0QYWxJQrGFcGjm8c9
         lRKoIn0YSHMBwOXS5gpPIGbKd078xs+q7Q9m5LaGkslNiiq8T0xwKXMRfWGPL++lUUn6
         XUQEY9skNDC8aOpog/YKL0dejFX2VZXjVQomfzH2T24hT5rSR2jsZ3BBMJn3HR8G7eFg
         p9PA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795959618; x=1796564418; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SRj9BOqAYCnF9kXcUZnA7Bhyn3OpCEdB26PQEftZvVM=;
        b=irRxOVhBnrvO1AXI9oxFXOdSCjq+bSwc41TPeqeN4Cb4Umd84QBImdRGy59YyAAPmR
         940b7viDvk4EUrQex8RUVTHyHiu5ubqRFJsGuSHXvEoTgkltMiz9ZYXGHDsxydxqAR4f
         NkxThQLX4HcIhZfKgACf1ySPg9wXiB+HzcUXOWPksPs334FnQn+D5aJR0KoOIiBaoqVJ
         JpvFsg0L0MmRxSl6rjPC2fyjrPibVPd/0hbnEBD9bCBRYZ5G9BDRGyJ0n6Mo/3jNUf/B
         YkiT0dhTWcQgnfMpfxLHOWABpnYu/ORiReTtz04zVsObR5RH3ZMG+a209VZl2io8oAin
         lJbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795959618; x=1796564418;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SRj9BOqAYCnF9kXcUZnA7Bhyn3OpCEdB26PQEftZvVM=;
        b=feTEedhRONdHV31WdcTQvjxdSB5X9mU3Z2g+wrid6+Iww5B+d3RWgBwOg63lywFR2+
         8v5wOegKE/SRBfk+sntgnv/TJP4t4GefGCGmB8z3wxF54L5KJ4/f8ze5OEYS7R28sQkK
         eIVzsMF7YDI2KPuRfLOikU6TlNkfJEb+Dq6c7y7ynSQc4kJCmohUSgaoU/j5OgA1gCbG
         2cAtW9f4ZCoQDp9lzjEo0vpZYuXSogorHuUbl7dzgInatXuDgavy7i89vW+/M4JEM4V1
         uK9dOgL7fXoNpPcq6aMnojFth+KQDt3Nl1rzjuchlU2PWNDjnux3Kj2rBsmdht4YiDEY
         pLHQ==
X-Forwarded-Encrypted: i=1; AL+hErFz1yWBtvpUdjvrzIhi4zdet7DMkW2W+I7mFJjz9pCp3io7lV1urvI4cCCFxCrQT3+EVNxyHxDizfbiTns=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tPzYS3fWBUUo4X8NGTUuvy7iVuY4zuJiY3wk/9DfYIbF0RHL3
	nSNM1CYzQGh+PwloNuaHCf4rj+ewGkT27e4CTEvDw5SFoTSCjo0Gy2qFG0rqFTk9U6FMjnwliEy
	FXtWsgwhQV9Qk/Q8A8VgELC8twpPiHA==
X-Gm-Gg: AZFdTZf24jsTsyghU3QT5ZF2u2rIe5mOAtfFfBeiXSfXo1pR2760CKYAseRwSBTnP+A
	pxpcwuU4XZ7YChbiTMOqbwE5utjlqkpxTYSL7syi2dwvFb9OUGRB1KPDjhCkbQkYrkhSGZ3Z9OO
	sWYCxzmn5KUnMr9CdvVuSRSFcuER5nbqaMdeydmh45JzXOzZrzTWgmftjGY6wQT9G8NLLHxY7Xg
	peSIiMUnY5fzuh7kG+e3t4HxDGGo9OGO97f1kdJqPorlcqN6VXWWqLo+0GuQkeTdSm/5p3On0Ob
	MNXXOcQ/CgAl4dQKI4RoC+btM/KH9MVeamlPIWQHqcI2APWDTGXzNkWXGMJjVtQ9dIpUNDqHrKS
	Ss4mM2W5ubOj+NUk7FYjWXUFigTyGOHVl0A==
X-Received: by 2002:a05:690c:c4f9:b0:8b5:4dbe:283b with SMTP id
 00721157ae682-8b54dbe2b44mr80401027b3.4.1795959618515; Sun, 29 Nov 2026
 05:40:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125022643.1169045-1-montrealtango@gmail.com> <179592208502.3146.8715233436463560934@kernel.org>
In-Reply-To: <179592208502.3146.8715233436463560934@kernel.org>
From: Vlad Banea <montrealtango@gmail.com>
Date: Sun, 29 Nov 2026 08:40:07 -0500
X-Gm-Features: Aa3M54oj6t_QqDfdOgiT_mmuxJieuXFnZR6Cef2BNvS_A1z-lBOtSVSmu2Dgsk4
Message-ID: <CAODTFJSonuueXOhoX6F84TgmeGeZVTB9Mu-ULvEND91X742pNQ@mail.gmail.com>
Subject: Re: [PATCH net] r8169: recheck the TX descriptor after a vector-map interrupt
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, hkallweit1@gmail.com, javen_xu@realsil.com.cn, 
	nic_swsd@realtek.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> - [Medium] The patch may leave the same race open on the RX side.

RX was checked separately with a TCP request/response test that leaves
gaps between requests, so a frame stranded at the end of a burst would
only be picked up by the sender's loss probe: no stranded descriptors in
20000 receive bursts. v2 says so in the commit message.

> - [Low] The flush read added to rtl_tx() is `RTL_R8(tp,
>   IMR_CLEAR_VEC_MAP_REG)`, an 8-bit read of register 0x0d00.

v1 read IMR_CLEAR_VEC_MAP_REG because that is the read Realtek's own
driver does in the same place, and I kept it as is. Any register read
works here, though: with the burst test that showed 19 TX timeouts in
31 bursts without the fix, reading ISR_VEC_MAP_REG and rtl_pci_commit()
(ChipCmd) both gave none. rtl_pci_commit() is documented for committing
a preceding write, not read. So v2 reads ISR_VEC_MAP_REG, the vector-map
counterpart of the IntrStatus read in the legacy handler.

> - [High] This problem wasn't introduced by this patch, but it sits in the
>   loop the patch modifies.

Agreed that it is independent of this fix. I can send a separate patch
adding the read barrier if that is wanted.

pw-bot: cr
