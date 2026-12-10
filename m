Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862453;
	b=hRD3XFsOzORpL6/JVLYH/0V02ku41I9qKaB6oNFmGdEtjeqCf3oO3YtUqDeCIup2nTmd
	 uamYUN4Vk/uCEjqRt730DWCFoxwfdav3AUwYUeHdPQAq27+4fGqt4C10kBOAtp38OXMOA
	 0NrDnx2tU3feRsaLu/ajw/na8LA1O0fsY9pvi1Yhnmh42xiyIhfgmiqobPCI6mx34hjkl
	 P4aR/Y1EoQmzuG95GF0Y3S2mYuFRjZystHfYfSmiVIVLl7SKYIiEuNGJSMEzodmp6+awa
	 nnvpdF7rctWTC7IaNOaZkFkFxFV0GOhq8r+AU/5Ow3PaAz6ZGr/bIFRl5izyIOcMT5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=0bwekbWNRnKGBTxoIm3Av8Wl8NsBXhXf8ZQo2Lp/hF8=;
	b=JcPQjwRm7HKx9rbgP8rp7s5j8dj60qJoqH4pW8lVGQxC6m4sMNQ8tdT3Dx2a1aW7gvq6
	 h2ytDBsZMaWmH1BsUimAI/Pe0wRygbVGpSFQB3rJG+MbPDsAN5cZ6vUnQ4y3cW645Gog/
	 ec9LScZXbAfZ2TF1iEjGXBbMycalIOFv1fk9fvhZl4aM1WFAUYS4zSmgjtQHs7i6JqFZb
	 9WWKPJ5ATm159icNV8n2FNtBxT579PALuZ84UD4kUVmwNgS6uvp3MqEaPi4C42kGpGYex
	 fmMZJHVOW7MHv66S2MMrAWKauxYMWko/jdopoDWTKQNRfLTdUOkdTd4qqf5szQ6Pxtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tlAxJGqA;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8A1606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tlAxJGqA
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4c2da74c0so9917857b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862452; x=1797467252; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0bwekbWNRnKGBTxoIm3Av8Wl8NsBXhXf8ZQo2Lp/hF8=;
        b=tlAxJGqAjlPKqN9dAvCiANFiqjXWDAf5Vw1meqaJZz2kcsD7YaphQdUkzwrs7Dahir
         dxAI/1KNiWE5y6o4R2kUeo4Kwan5cDv+vozcfuybPdmmlUkT+S5RsXn5QfATSdNwR7DX
         TRPmB91DTmsrcNPNVJ2oY2KzpyNvxlRqghP4c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862452; x=1797467252;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0bwekbWNRnKGBTxoIm3Av8Wl8NsBXhXf8ZQo2Lp/hF8=;
        b=lMIPY96/jPNtMUdPQf1nuigtltX9xYZuv2zMORV+8+AM9rimN7anbRs+TrqZevx/LA
         zs0PVnqp7TrTi3nTuExU8j6rgpWKq+DJoVWof5KrzEpG3PHw1GPfUcB4gJmrpUGn5CoI
         pJDybmOCSUqpwi1cBu3ggKOkqxvSjkVbijx2esoqhpi1iyqTtqt+kOjGfumEvltIZqki
         O460QMXJlrMpZUI7q5+qiXk/pDZIVRiUXUFHhXGUulQWzIyqjOxEjbvCoJhvhSqCwAgm
         vpZtfjTGJrrpE7zSCn6TdO30zdAgfI3CKtL4z8ZmnXgX7o7UVe3Xsnldjm9KKqwq3uVo
         pfCw==
X-Forwarded-Encrypted: i=1; AL+hErF+4DCb7zKBG8RI9FbbO1uximPjJ00R1kmHCOuqHIlnMvG1BIq/su9CJr0K6Ay4hAC/vzJjRDgbchXcZMM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ss/e6qfW2LXflIJGynNyo24fNxn8CXwKsDnR+PUyGJoFAGaa1
	NPXiXDusQ+VUWQULNDGtmINSOGIH0fslm6lFq34K6YLvsyBQ1STWFToCQE6WHiZc6qw=
X-Gm-Gg: AZFdTZcEMNEwuw7l96AzEzSlSLrwALxLTY6cw4DupMl+5SA8Kv2m8qTjQ6o2ggkbwRH
	Rxw32RldwFSrq5mKgZ8oEoreo+XwERSpIxXbnRr6RpGe/5oHgfgbXYfTUeMfC5J8GZ/DLGPkWky
	NjV79YvAQpVp1RpOCZACPxQzPkB75V4rlGh4/pKG9QbrsOqsNMZCg2VlEdPfR1cGZL7JxyHfdVW
	g6dDNESalZLlQce7D8D5kx+9ZIbB73FIVUHiAvCXbMwYeCSgtb9yS7aJG2LzK1B4TCJ+HJXhBWL
	mGSZRfcMWkCnWnYfLpWwN5e1BncH7kZlMYjhqXPETWNE4mLwpu3t0rteP0jqrcBY3DvbCz8MLab
	YF7Mhi1jPmoxk6fUCbxJD0Q/fEz4HnYCN9B1IVpN8JTk3Dvvip6gg5shxHaXIOB4T4b7RR3rFT6
	r7XRajjbyBE/x/e0sO0xo8i4kMhNqVMV9zrpWLmmuWsOdYSdpDWarwrsft2SobbqYzQfugOX71P
	jCBxcjr9ZTylUJekDhQzYbzqD+MFrc9btilw5aGW4aV7/hUlXM93FwkU60BoCGOWle/C5ZuKlVu
	UqJtURjPgBGvzlY19yxH3amthHdNpk0SsdbSP4BL7AghyXd1Oyle05WF6AbmC2cxqdt81nhNztf
	P7eL2P5v3wD4xMDP238gbLJ5cDTKyEi+tsOmAnwhfGWOqVPv/Wub++pC4nJ38Whq0iBPgCDGEup
	K16JH2nQfC0t6pIt7WCfoAknNZiQ0vBtRpWAODuLC9LK2UDgeb/Ydo54BRNr5EHhlb8dpOsQTCT
	aMDR/cmgpHtsEq/BJA=
X-Received: by 2002:a05:690c:a6d3:20b0:8b3:5f18:7f81 with SMTP id 00721157ae682-8b735b473f4mr9534577b3.65.1796862451763;
        Wed, 09 Dec 2026 16:27:31 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ced56sm17134197b3.34.2026.12.09.16.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:27:31 -0800 (PST)
Date: Wed, 09 Dec 2026 19:27:29 -0500
From: Chris Down <chris@chrisdown.name>
To: Filipe Manana <fdmanana@kernel.org>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 Filipe Manana <fdmanana@suse.com>, kernel-team@meta.com
Subject: Re: [PATCH 0/2] btrfs: Fix a couple of fsync bugs in directory
 logging
In-Reply-To: <CAL3q7H7Umb69NKMVKqSENDjVb2SSD1O1-Tc2PKp_b8vOoaV32A@mail.gmail.com>
References: <cover.1796839761.git.chris@chrisdown.name>
 <CAL3q7H7Umb69NKMVKqSENDjVb2SSD1O1-Tc2PKp_b8vOoaV32A@mail.gmail.com>
Message-ID: <axnx8QjPqlsRsUT0@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Filipe,

Filipe Manana writes:
>I haven't looked at this yet, but Sashiko found some (potential) issues:
>
>https://sashiko.dev/#/patchset/cover.1796839761.git.chris%40chrisdown.name

Oh thank you! I kind of forgot Sashiko doesn't post directly on some lists.

I am a rank beginner in the btrfs code, so please read the below as my not
very educated thoughts on how things look to me right now, and please tell
me if you find that I've got it quite backwards :-)

1. btrfs_del_items() failing in btrfs_batch_delete_items()

Hmm, this looks like Sashiko is correct. As far as I can see
btrfs_del_items() takes the items out of the leaf before anything in it can
fail, thus the async flush ignores the error and the hole is never
recorded. Recording the hole before looking at the return value should fix
that and I can do that for v2.

2. The trailing gap in log_dir_index_holes()

Ah, this is my bad. I had thought the last range log_dir_items() logs
always covers the tail, but it actually starts after the last key that
existed at that point...

Logging [prev + 1, last] when the walk runs out of index keys should work I
think? I think that range can't cover a live entry, because indexes are not
reused and insertions are flushed lowest index first, but I'd be grateful
for some extra eyeballs on that.

3. Distant holes in btrfs_batch_delete_items()

This also looks valid. I wonder if it would be better not to record
anything. For example, I wonder if we could COW the leaf with the
directory's next index key, so that log_dir_items() finds a changed leaf
next to the hole and logs the range by itself instead. A quick hack of that
passes all my tests, including the two cases above, but I don't know
whether dirtying another leaf from the delayed item flush is acceptable,
eg. for the metadata reservation. What do you think?

4. The overlap check in log_delayed_deletions_full()

Also looks valid, I'll check against the first and last index it copies
instead.

>Also, do you have test cases for fstests? That would speedup my review
>(probably tomorrow).

Not yet, sorry, only some hacks and scripts using dm-flakey. I'll send
fstests cases along with v2 which hopefully I should have up either tonight
or tomorrow, so there's no need to go through this version in too much
detail.

Thanks for taking a look!

Chris
