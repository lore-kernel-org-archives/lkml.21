Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672294;
	b=j5Unz7T0sjxD6zYf8OmKBPDO45Je1O4pVthyMEV+MNsaVVLiKNG90/9naXdaCCZj51nF
	 ARi3jKftBu/QS8wzb9SW7z06qo3ahrbUfWhqrsX+c8bfi0EHoqlKz1ykt59Q5V+Qu46fB
	 2+KKexbhTkWnfb/AvPvQNOLc63KAii1LQ9b6NdiN5sM9YICT8YXJR4JcYBq0UOS/Ihz3B
	 OA4af+rNJz8vlwwH+zeh9FvM+CrfnUPlJT89N+DbBL/fAq8Xq3gtIDyi0QRXozjHeipvM
	 6jhYmLHN48i5XDzXRuv2kKx5JC8dpU8Pu/mgEimIU+0P0Vbov8HsTMBqt/60bp+vMhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672294;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5C83kJnQ1ZgwQ/bwZt6nfdTlQlrSWQ4j1+HiAnqXm7A=;
	b=vyOCm42zb0cmT60ikDiFGIamEMrJGPBxL5QwpBRPSEbjC5IOkv3op08KU2SLNMOCwBmF
	 vzl5gt2D+YsSjP6gyqdqcxLP+wt/OKdY6JxghiyZCsqyxDc5tbeCkSObfYjBGrtNYkeVn
	 JUUOhx8uvcNhkhwecNQgCF2b4b9gTUMRdITWVngQ91SZX6cSK21+ZSo6Gf5JMS0Bwt4zU
	 R0lHj5Y2NDMpHiLRQGVXQREAa03rudZGIy1vZ0dhDJyDA22YCM0WyUYjZXHraB9UWXQFF
	 NcDANe9jdozC51Ba0g7VLChVUpDh4qVw8Pja3qmMoYQK2ZIQhT13y5fgK85J1m+gP/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvGflw0u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1E6606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvGflw0u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 708651F0093B;
	Mon,  7 Dec 2026 19:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672294;
	bh=5C83kJnQ1ZgwQ/bwZt6nfdTlQlrSWQ4j1+HiAnqXm7A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RvGflw0uHNeoIMgy6PmQKEKPX/l9XL3vE4kVg/8VclJnd2oxLuFLCjAfcs6uhvh/U
	 w+wE8G1Ro7hyeNz86eQ7hlcIUU2+Rz53644EYLIDUBR+/4MKe5259EyyJbX2W/cRSV
	 ljhavbxnQPz7GTcs7qDg+CLvj9yOcv6eCqJwqOhaF1u86HCzu/rL7KIJ+JI05UERHu
	 1vbcTnLviVPFBqa9bj9m1MecYu2/D35NubskQqO3xVoae+G4jpGgqurtcADlsYIQcR
	 cY/618RJsxr3qYqIsfSDp7gtahlzZmfY7nf95BxQedSo4xOdYsU++ybj/xSXxpS87l
	 ND8ZnUREyz3sA==
Message-ID: <269b34ad-bbea-4eaa-9988-5bc07dc6e0a4@kernel.org>
Date: Mon, 7 Dec 2026 20:38:08 +0100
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
Subject: Re: [PATCH v2 0/2] mm: remove unused vmstat and folio refcount
 helpers
To: Matthew Wilcox <willy@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261111-unused-sym-core-v2-0-3edc7fb8581f@amd.com>
 <179456369702.3609.11370807693107108517.b4-ty@b4>
 <axcF6uT1__eUMPHp@casper.infradead.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axcF6uT1__eUMPHp@casper.infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 20:15, Matthew Wilcox wrote:
> On Fri, Nov 13, 2026 at 10:54:57AM +0100, David Hildenbrand wrote:
>> On Wed, 11 Nov 2026 03:34:32 +0000, Shivank Garg wrote:
>>> This series removes ten static inline helpers from
>>> include/linux/vmstat.h and include/linux/page_ref.h that have no users
>>> left anywhere in the tree.
>>>
>>> I found them with the kunused scripts [1], which I wrote with LLM's help.
>>> The v1 cover letter [2] has more details on the scripts and how LLM was
>>> used.
>>>
>>> [...]
>>
>> Applied, thanks!
> 
> Please drop these patches; they are misguided.
> 
> For example, folio_ref_dec_and_test() being unused is an indicator that
> the callers should be converted from page_ref_dec_and_test() to
> folio_ref_dec_and_test().

At least the virtio-mem user should be converted to frozen offline pages, not
folios. So folios are entirely wrong in that context.

put_page_testzero() is more interesting. I think at least the page_alloc +
page-frag things are also not folios?

folio_put_testzero()->put_page_testzero() is clear.

-- 
Cheers,

David
