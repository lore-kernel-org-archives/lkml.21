Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174824;
	b=1Ga9M+CeSN//Fpp64cn6eXTtMWI1HsO6NGw2tvvWed7IEAF9OUusI6r1KcXKbrBjAMil
	 Jc7AUmkjQIIar/EMFuDCLsDrW3dBmfDGePkqZbMiYkldyNfPCc0I7+1xirzMWBw1ePlAn
	 9thruzn04H+3wkT/aoeQX7JgqKfjhTRlkbqr/uu5bjwrYbDa1vEthp6qPlbM0BrBXhBN5
	 K1wFLA2h0hScFapT16hoUhy9MQoSTBl4vdWafekf9QKUSrPQWJ1RCCUu9+zeEdCS1WyJk
	 J7MBSUgwhCQ9JffLwGUD4onIO1fMRBzHZUCLFpXhRoWG4kAco9F7PeMegt+oWd5c1Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174824;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qIHuPiU+hF9NSTDPx7Q0P4GZi1Qj7oBj9eild/f1GeE=;
	b=C16rTdx1EtfNlRLVHg6uoTO4hdex2Zn8wmCTlQL2Ao59eSiqIzRRe+OMQrHicA85EgUw
	 YzTyay50+YvWU18zzQZFG36YrADkSYmT9jVdTHuxCDua4ZWhmlEEJP5pZqFTeNTw8dhOd
	 1+/rtuokJEXueixdPy5xcx0xBvXhaF9+IsTKtqe2yM2UYAkhftoXmWObenBb6i0LNnCTu
	 hhqVy6fehUQ2Slw4P5NpRPq5izig7P8lw6J6UT0v6mq5EH4C1F7yLK5QPKxbizjDPBOlx
	 5mFT6QftZ/7lIkElz2pBckXN0ybSEfSwKEUM4O3CVC6/GwomdevIFW9rO44Da+RX8ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=uHtK5WL1;
	arc=none smtp.remote-ip=91.218.175.221
Received: from mta0.migadu.com (out-221.mta0.migadu.com [91.218.175.221])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0788606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0788606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=uHtK5WL1
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LtNPBvdr6ArphzCAAEpesOY2i9FyYsMVg8blxTAVu9Q=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796174820; v=1; x=1796779620;
 b=uHtK5WL1f66DmSfcsiSKLFxlYdJcyvE2F0vUi00tB7Fvp0g/hXQHfpxCmcXNnXrLB6yLkmJa
 UvM/2AiVdas302eSO/TN/nPNYFOYWZzTRcD1hCTybJVfc0JLFoa989/98DIWROjEzQDtrm3c6wA
 xGd0lgImJ5NsSwQxjoh40Jp1r1aD4NuvC35aZsRV/uLHy72N+9pxW5g8gsKEHD3pDepVpxQ6IKQ
 qFVFlBquqhfoB71uvkOPhcfsOLduk8zYHcrB/EoNYBtwoqNh1M1Qo0DHR/jMK9nJSCqZf4apiHu
 OR7kVCa6ZobIJ3kNJIwblNOW4GHE1uRbg7QGXGvSTIZ9Q==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b4af0f804f2a3878;
	Wed, 02 Dec 2026 01:26:59 +0000
X-Mizu-Trace-ID: b4af0f804f2a3878
X-Migadu-Flow: FLOW_OUT
Message-ID: <6f16bbf8-b8d5-47cb-9969-3d9233bb0453@chenxiaosong.com>
Date: Wed, 2 Dec 2026 09:26:56 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ksmbd: delete only the stream whose handle has
 delete-on-close
To: Namjae Jeon <linkinjeon@kernel.org>, Ian Bridges <icb@fastmail.org>
Cc: senozhatsky@chromium.org, tom@talpey.com, gael.blivet@gmail.com,
 linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261201041029.2181504-1-icb@fastmail.org>
 <CAKYAXd-Hw_kA9mQ4iYcwvqxEXofS02gkwkDVeOtBHJSV8Vh+_w@mail.gmail.com>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <CAKYAXd-Hw_kA9mQ4iYcwvqxEXofS02gkwkDVeOtBHJSV8Vh+_w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

That makes sense, but it seems to require substantial changes.

On 12/1/26 22:34, Namjae Jeon wrote:
> With this patch, closing a handle opened with FILE_DELETE_ON_CLOSE
> removes the stream xattr even if another handle to the same stream is
> still open. The stream should be deleted only when the last handle to
> that stream is closed.

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

