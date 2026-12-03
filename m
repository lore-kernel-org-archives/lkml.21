Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262415;
	b=sYI+NguHcX9bv0pUaBmx5+IqxshvbN9LeHP3J8G+UselofnIo7EkuvONtlboiwUmp7sO
	 0JhzN+Qy+uIYeWy64TlYlQpzv1hushNFEwrhEzYkdk/bx9ofANbMuUFRJCk3ZHn5VelBh
	 mkdDcZrWs8A3csN2V7DBvk8+TO+dlbbGx2aMHnrM6YgVBADQEr2T/mZZDDnssKNHFnBgV
	 Olc2LJtm5hSg7UG707HEzPPOC17h2ERBpk+PyfgimkXWZnDTyq5G2pNMkPtR8vsuLu6HA
	 OsfsFeiV73OtZIEfaHACY5vV4u8FLoR9ktauqJ1kxC+fEszs73ve0HdcH3+yJdCWs0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=u8fEX7JaIdr5HO1MXnPe8y1rk7J88x3+BW19E99bDhg=;
	b=ZbOorCPYZt6AH+Bbbk94jJXMiQ3atb5M/wPFURQ7aHVYaiGDhH3DzuqPxvn/CqlD4/F8
	 jmdkqENiEitxJfojspd3gwyg0+dGjDXk/d/SEuYl2pKeCwTiOOny8f/eOgLXv+qZjkyz6
	 cwXkZTxqw6ASGPTSedOVtKFmXW8cOi6YVC4oOj5Qg3zn1B0Pk5f9LfpVLyBtC1txLhRn4
	 W9l9555ypsPwrSkCLS7xkobjUBoIJLpwdbmfVVjUTjZGej46YPAqhGKHaCUx3+vJUtt8K
	 yLuWiNiT637ZMZKnRdW866f05gXgBO+hcbLXNqo+C3AMnHKkFLCUOKN9LDgcRuOAq0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AoSG93hX;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF962606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF962606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AoSG93hX
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso8214629a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262414; x=1796867214; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u8fEX7JaIdr5HO1MXnPe8y1rk7J88x3+BW19E99bDhg=;
        b=AoSG93hX2ZRUvpxAfX1rrK6grq497TknJu0nr7VdnS7baWve5mWNk9uvgZI3l6bk1K
         ZDRPvwAX9RDROYUvrZd3B2QthXUB0+vo2FaSw0mPAaj7WKQQ6YjZZIVQsOCQxB6AELlE
         n2/BGdPDRqL/gfzC2k0ae/tUjMcv7la4lG1h7vIhIDglWbCbmCoHTKxuMY6Enwo8WVKc
         e2Ym1lev13qdsxq25FxuxhCz8N95BzjxOwyKD3EgsAmt0g2MOptg7rg8NtUoz850XjG/
         p+OM2iVmp6oix4TD8Qne9UPtpQ6RaRA3+YX6Dtdi/98Byi40x6LthZOawgL+YKqLfT19
         uwtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262414; x=1796867214;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8fEX7JaIdr5HO1MXnPe8y1rk7J88x3+BW19E99bDhg=;
        b=aPugnlw9SxRsQZF3qOAQJSvJrK9eBB1fDpG7d8WPuXVW78hsAFbQrkbNG0Fuz08+j1
         suRSaEoa3lc/lcnsKw253XkdgCG6gEfdE/QExwUrt2uTrEHQjw6UpnzMsnMHn/vGyN9z
         oS/vN+CU8blJfXRTUy0B+mufdhzlB212Uz4DSCN0P7ERd2U03InGJjSSD6/aYrQvw9AW
         U+jhmYo8W+b3hdlTKt2+BJkJyVAkAAGHxCNVYrIvdOKezzcs/aBkZc9XHDHgat351aIk
         JVraWp5v+sH7HNXZkxeL4/H9wm8k3nntWH5ccqFytF8bJlqHUiL2i5MqxDF3jRNh7KwM
         vxRQ==
X-Forwarded-Encrypted: i=1; AL+hErHBGdsKtCO+aarnexxsg1OgVQJhk966ZdS+L9gWa/k8HQcpRFuWGAhjr/oHtmLyTreYmHP5610/dB/iBrk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sNStwyko0SJ6mwLOyPJPT2H2YRh6CnxIqB/2jnWkzTncKEuoT
	8AZzC4hicBLbLMII7sjenTdrJ2y8VnRk0RMfwhO0uSrAp1FURuoAIi9b
X-Gm-Gg: AZFdTZe3LTch+hOzuNGNaIHQdFU5wUCkIxNd2RY0j46SgIlgiJtMs8grXQtVDjwqvAU
	HkjdXUV4j8dgyD8nRPzUvKFltTJfe2kFgABn0SCxPVfp+zgRUEmLKjiwftj+L0PyYWjT4jW+4h3
	iYtXItd7/UxFVdz2KqyI1z/GOm20F1tT7/f9ueFM5eajBD53j60GNKI0SEcwCRl7axUkWzgBRvb
	ITcaT5jGyYELohExjjWuvc+tWJSfmFNY+wA7TdkvELMxylf/DaUXyrGI/zLpMU56cKk3fF9I2hE
	ZdmHpdbcJVPvkNevCQaKlFs7jwFL5rZ2+SabR7nMTTt5WO7lYJaYv00+PRDCL+Q62jy1IpD8P8D
	1TFRAC2PWhl3YM2FKRTyyIlIZqNaLubDv5u5bm9o2wLRnvwbHCqhZoIy2fgNa8/lpY/x6gdoQxS
	FvAT2dl7q8x+ccRRZXnq8g+tPEoFplWADOyS+Lgie1uHTFshCiulLEuW2LRUcnaBe5rrvIoBW2K
	2ovCarZ4ToE4g4ggxU5FwyzOZW0mgGjtN+WsmqxSqNhS0DRWCv4SZKaiRwSdsJyJ5huB4usau/o
	NlnDON0LPUp9ahH73gYYsz62sjH80yg1CadUzZ1c17XoLxGq1PVMQxalUsam0qDO24UcYPcXoMH
	ISI1biiMVeUcNEGtXwDm51yVMNjAcKO/y8A==
X-Received: by 2002:a17:90b:388c:b0:3b0:a378:1cf with SMTP id 98e67ed59e1d1-3b41c9b2d39mr43220047a91.22.1796262413771;
        Wed, 02 Dec 2026 17:46:53 -0800 (PST)
Received: from localhost ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm1638772a91.15.2026.12.02.17.46.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:46:53 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:46:52 +0000
Message-Id: <DNAPVSIKSAP9.3OL5IE9B4V8MO@gmail.com>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Gabriele Monaco" <gmonaco@redhat.com>, <linux-kernel@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>
Cc: "Nam Cao" <namcao@linutronix.de>, "Wen Yang" <wen.yang@linux.dev>,
 "Tobias Schaffner" <tobias.schaffner@siemens.com>, "Viktor Malik"
 <vmalik@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "John Ogness"
 <john.ogness@linutronix.de>
In-Reply-To: <7d3ff99e29991dadc6630acfb2dfef867334c66d.camel@redhat.com>
References: <20261126130004.127155-1-gmonaco@redhat.com> <20261126130004.127155-6-gmonaco@redhat.com> <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com> <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com> <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com> <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com> <DN9PPGBRV63F.21DUTL1IQVKIV@gmail.com> <7d3ff99e29991dadc6630acfb2dfef867334c66d.camel@redhat.com>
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

On Wed, Dec 02, 2026 at 08:41 AM Gabriele Monaco <gmonaco@redhat.com> wrote:
> I tried that but since the exact rodata string isn't known (I do something like
> states[id] with variable id) the verifier didn't quite like it.

Are you on mainline? Then it will say "R3 is not a constant address".
bpf-next accepts states[id] since
commit 5124dee218b2 ("bpf: Allow a range of offsets for a constant string")

Pls try bpf-next and share the verifier log if it still fails.
