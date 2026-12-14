Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287301;
	b=rv1AaeqrPE3DoE4IGgAD7xxX8Bd81jv6XOkDhH4Uz3fYagIaRfh22l+MQgOrlRDEQKhr
	 7ZtFJDbcCFg3dCj4SN7wS1qCIcGXooOM/XzkOTU2lMg7WSmxjugLwgCCfccmTDJmTK/Mx
	 l8sXwXetm5+1ck5+RJek1T/9Pi+k0ar5DVoXSv+fuhFkDzEjnAcM6n+1p6CLOhG0bboLD
	 Sinijtw52i9/n0AoEJm9WowKATIJ/MWaObyo3J0TRaWZ0A9rNd1HA61BT8dzMLxeW5jYo
	 7oZUu6B/27j1YfN8qOp+x+DX/MX1mSKs30pwFiPCJfO9brJFSQQyPD/+OaWnjB+0BLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
	b=iWcG/YrPpfKQ1SohHzzFyEfCGay7p03LYmzXNEsx7mt9BeEWKeJyYA3nNhWr97x5t91V
	 6dFHhh0rarGMUdpryy0BFKcuk6JQbKmNeMgzS95lwq/XHAWW09+VWAOyYKz5dGvEWajZl
	 M11EnPMtwXzqYYFWhawi9M8aahPNXDXhCzFjsvc5kwYG4W9u3gsi6CB86A+AhK3Bm5owq
	 UHnYcP8EUqDfbaNTWhsYxNIlyxOhOvu0OHrPKSD3ho2Ns/YiDKAmdtsjwTLYDJD7wVPLz
	 D01WMdA4EKzx6f/t91BCdgigTSwlASNdBXABU6h5IDZ8fmkyf3JV2urYYf5V4SstP0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JAUq3efZ;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C05606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JAUq3efZ
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57fbeb95fe9so120138b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287299; x=1797892099; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
        b=JAUq3efZHRAlGVibQZD+ro1pr+IAVOIUnjogkjtGNj+lrEA5SPHBIbwij3QyoZW8q3
         WX9wrjQpLnXVVfFWBoPED/ZpLuEDWjVahyAvJZb37EiY4aYpLgffZGk6QLziFAZG++Ar
         ygFKDlJWMdAwB4RigVOR40EyhIfKNzHtdHAfU7Cq05dB8lXTAHv0cQZowaQ2iAfmKP4+
         qucpaV/0ePVHmP7Qz5S3xJanv6YaV9k3XHz0b7rnfvhCIsE9M4ZtmxmEAHMN/MUcxcXe
         LJBIQ1/UVfiGuxhZAv2N4nm/lf/3k7KS47EPE/pKS98HRcn1i5l5OEmkJT/LI7SSVwH2
         G72w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287299; x=1797892099;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
        b=A+IXzr75gABszMasq1+yGh6T6G/LZMH+/PpfFNDKOpnC0Ut98J0WtCIyHzxzMorDQL
         cZLAp88J0sCe7IBhMK2YhMCx8HD3g0e1O6KMae/EcyTTVDSFPeRCqJ7x/D7QgqYojT49
         waN3AB/bADTcOqJyM6A+ePthJtWp1yzgP6c3dWcU9SylappLJrlgyb9ACy13j9KJaL7t
         ooG+iMmrvJdwYWuz8xQBXGuB3AoGMfqqpm18xStC6Eqaixmw40TfolnS3a+PQtxjgNGn
         jvH5wLNYIF+Kwyu9tqKD6XllpqHgkICii9U87FIyFY5Ug4ot9WaM8CCE2Usm/F8K9r8b
         glgA==
X-Forwarded-Encrypted: i=1; AL+hErGnyff0sOj+JSM6lR4GUPE8aGCUfa372beYfnOXCDjo2PB8psUkqls/nN+RVXtYyyziYhjG3BxdxutTGao=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Zveime6agtxSgF9W0KNuvN4vrCOSRCEhXX6CUC2FPvgxLnSD2
	P0GJKdfJsxqTjyn6HTHEyQy4kTFwiEM+042g5EVEY9FbFDQTwsthwFPdfjFHl7LkRjVyXKgYMSd
	3lQ==
X-Received: from oicuj13-n2.prod.google.com ([2002:a05:6809:22cd:20b0:521:880:fa1e])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6809:3c7:10b0:57e:81c5:b01d
 with SMTP id 5614622812f47-57fed857f5dmr5679761b6e.9.1797287299333; Mon, 14
 Dec 2026 14:28:19 -0800 (PST)
Date: Mon, 14 Dec 2026 22:28:17 +0000
In-Reply-To: <20261125221635.1419707-1-elkin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125221635.1419707-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222817.2476004-1-elkin@google.com>
Subject: Re: [PATCH wireless] rfkill: initialize work items before publishing
 rfkill device
From: Elkin Cruz <elkin@google.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Johannes,

Friendly ping on this patch from two weeks ago in case it slipped off
the radar. Please let me know if any changes or a rebase are needed.

Thanks,
Elkin
