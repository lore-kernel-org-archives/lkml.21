Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329279;
	b=IE0YQTbIbPNEaMKeEpBngPNVy4DPMxQvcpd/4M3VBNMjNg8R6/3fQUHbAQOL46WMC+nX
	 tjslK8dD3rnEVadrFCtZCwvZjYBIQb9q7Zk6+D2lcqclylv+evw3sosSKurNcm8Zx0QBp
	 BikZpW8bci+ksLjqecGiOYI6wEILIx7xXWyca5S3c0iv/Y2YkczfWxXTRPX+ohkl3PCT3
	 vICwHO5IASxSZm0bEm4sb4S9ov+koYFBVA/E30SUQyRPKadKfbHn8QBmBC6IkN+A5p9Fk
	 6dl8KUSXjb9rRYmDeeybAKLEllp3aZ87cRsgFnXRMk0zZCtnBZl9U10+xrm/obtB2yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=35OfLOnyYgNQNXpZUag2biUxJ94pWwN+j7saIZJuWUQ=;
	b=yOCqVMdRhOl1fEnqE2grLBKM3CTeESRi1nWJge4gRzChbUEjcMJR9QZTd46/of47zXKj
	 Y8YFYAsgX6NNu7lWmGVmSeCrCOK5Z+gtqwbTOK8fKrX+8Bwn6ll/srtszLzc32SGMEmqg
	 zy6chJ7PjRAsWZ7OTZXc9Pkhk46LXPXHAGpbT9IIpaVBsd5k1q1bAzbiPr2hBDagiq+f+
	 c0I4Z/rvFwyoU8iV2L2sQoXvXjxlsUdF1KbM0BWmY5LC0bv4daMw1OZSMzLksvk1U2B7N
	 Tzd+oUuPHsERvpWWot0niRYMt+z2RBhspS58tzNm41UvQ6XMzLdBn72PtDIAk5XogBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bWrAtevx;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA53606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bWrAtevx
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so291919f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329277; x=1797934077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=35OfLOnyYgNQNXpZUag2biUxJ94pWwN+j7saIZJuWUQ=;
        b=bWrAtevxaMTau7CgZsdnuFrUxK1FBynn7IZgbpcto+UMgv2FP6hf8Ug1rcE+/5eHiX
         VrvA3aMesIlRAaY2yZIVHxNQjZwXn9/DTVC00jzBGD6xc7H9XP/z/U0clIZPgH7ojVXk
         O6FD4lfEj/mwQsMHQhkPg/YBGrN/ZlpgIDzfJS/AWmCseWg7vGoQj2WjsRG/OTRVw/Lm
         cdSkJw0+gkJhFr3SpLjjhUqhWrt470hODsI555FTMjQOobeThUi5aZfvKpqFGJc422Be
         krmG1jLrIycYzE6+le3fTQDRxOpPbM+1K7c+oBKZvuxkf9y1Vx1Ags1y3MuOxIjTYV87
         fomg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329277; x=1797934077;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35OfLOnyYgNQNXpZUag2biUxJ94pWwN+j7saIZJuWUQ=;
        b=Z/raLwePwcWcVH556jQHB/1AWLNvEdpEHTxc7i5bO9a4rnL5/hfwEvK/RrFqpFFNVO
         yCP6TqW7TTOso2K0qI4UKpaDxy6AthjaNvWpwHmkP76z/H40m0yVAyamYewtUnIqxDyd
         87czClmeZUfL0Y6TSu3HqmTcWlL5dCtE93DNfGzVZVt+YBgmYkv0Tst+uMC+DHX8iQJw
         mHIkRVlwfTihfE+rq3haS9ZuDjFSo7gAKprKCbwsf30TOwrOeCe7s9bDW8ThGXKZbV7V
         fUJvWHQOuL5fX1PCvd90Wo+kskegnH9wVDiBbhq0SuXmbffELym/4FO99uaQRTWlpJSe
         pnuQ==
X-Forwarded-Encrypted: i=1; AL+hErF5v5tvI6Jhd/bLhKCcEsXO3u6kmlX8iTvqhxMLCduKNH9KnNKYdrb93hMlxV8UiyHu6cx5MjvlUMlpKRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKgoIU0MaJf8MGGSXXPlCXrCJ+FF30XDWSXQw+Y1jqA+812EMq
	wO0fqwBFsrz3WQpYHF6BsJ7eZ3eJ8V+AhQn5IkBdYdi1BAMwmUT0qdpr
X-Gm-Gg: AZFdTZdnzGw1uP+fdDL+9lWDKlMcKdPbbqbsubhvk8aJFD0oqkY6jAIqEYvMWw6yDHn
	SUZZE09jV93tMOpbc3dtijgmlFsL4Ov8Hf4qtUBiNUjw8ZVANQRWXRfx1tq5+cQI7XiOAMGI7UP
	G3/dtJT5MrYeeGI1efsw7j1i7DHglVS/kkBtUv60yhIH7HWyAcqeak0NMdr9ppvJpBbH3KDUu/K
	gxNe57XDgBhSoDQJJe/gLhG/srlvuSB1vmVIFrtS3fZbym6RCGgYKXARq+j34/u9YHRtNx5rQoX
	xKDA5xYASFZ/XgsBbfKGTk7pKjEZ2GP6EYl1LznZhWcM6XZRuwXciWl73o0K+6OHEU9Eaf+75Tv
	vFCQ5XuZRcqU2XVs27EJ8iH7uDWETqwgegaKh3iMmzDDcb7sfrXrY5uQ5wj4+D7oSqPQQJm8Hqk
	OD90NVfjeUano0PmoDFcJvh4tCHsO5p4gcqbyZa/2n7O14o5o7MXuHJ7y06hlGeqV1yNKfu8J1H
	kEbJF/pi+qkXtz9BjM0TqAntytFlDvHsip+vvYwITS7VXkiCVAMvKTrh+zYeVrXCoW0t4lolrFp
	1a5Kg9Ou+CTMFPsP2rIEyunMfx2bpZVQcsdRHv6Xl9aolv9ThqETAjjbOpkJ3mcsBQ==
X-Received: by 2002:a5d:5d02:0:b0:4a4:d03b:ef34 with SMTP id ffacd0b85a97d-4e9243a90bamr2813851f8f.17.1797329277173;
        Tue, 15 Dec 2026 02:07:57 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5820sm2364053f8f.27.2026.12.15.02.07.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:07:56 -0800 (PST)
Date: Tue, 15 Dec 2026 10:07:55 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Brian Cain <bcain@kernel.org>, linux-hexagon@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: bool cmpxchg issue on hexagon
Message-ID: <20261215100755.551f8788@pumpkin>
In-Reply-To: <20261214063330.GB7223@lst.de>
References: <20261214063330.GB7223@lst.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 07:33:30 +0100
Christoph Hellwig <hch@lst.de> wrote:

> Hi Brian,
> 
> sashiko reported an issue on a nvme patch adding a cmpxchg on bool
> operation on hexagon.  This is a pattern that already exists elsewhere
> in the kernel and probably wants addressing in the hexagon arch code:
> 
> https://sashiko.dev/#/patchset/20261214-nvme-awupf-v2-1-cef9745f09f1%40gmail.com
> 

This isn't a 'bool' problem, it is a misaligned 32bit atomic problem.
I'm sure the generic software support for 8 and 16 bit atomics
does a 32bit access on the aligned pointer.

David
