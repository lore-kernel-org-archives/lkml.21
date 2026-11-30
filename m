Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053954;
	b=tXBq8LwlqvH0cGRCL9v9po+VtgKuEbjMwycjT3N/KCZ7dJzN2IN5R/sUw4Kk46q15Fjy
	 TKl4E4lLUiueSzHy6lJEiuR+aT6Aeb++rrA3R1DqvzVR6V286Yb9uoncbYVeD2BLUALTp
	 LzfB7YIBqcyxKonpcKnwAi245tE0KQGcgAL4A8SMpzp7leJekcStbCC1SYDpovKYjeEZD
	 gURCRadqeGpbnyGNDO8k1Txh+a16fahXnpnTl28VHj33NL46oG8uZ0XZtX6K2IhHWkzy0
	 ZlsiZXV/2uOAL1CeMfKHqb740swcd1PpNd1lSGxnn/pjEhwY3JxPAKnficPIux4yCXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053954;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=i/QZlka4rjFvpvNKP+K0xt1crJBxGZ/8jpl6iJ1TkMk=;
	b=m4w9Hs43A61F2JzX12I/tZ8UiKBI+S9UWtlHsB+VPEO5DZpnznaM9zfQJprV54eu4iWf
	 rxA8grzqWZZbXn9U10cVNd7OZJ/BssCvuD7/jQVxvipJ+Nbx7iKJG1kKpw0h8OxhES5JZ
	 4JKmVQIVNNiNcUQgarBIlVrLCTRxCwKlcO6Tj4ErqpDfTShGXvXRDRchCcVriceM9YPZv
	 P4eRn0GzA0OBlwNkUrRtzO0y3oSj+3C5tgPLo62YIxHnbwylBbjUZVSYcdYborPUYUikF
	 eoFtt26fwMrP5s/DnIGg8BoNC71hb3IvQ6gcBttdpiNaLJxexG431v4SggYjRB8ToWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FJHPA8Vn;
	arc=none smtp.remote-ip=91.218.175.84
Received: from mta0.migadu.com (unknown [91.218.175.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8B7606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F8B7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FJHPA8Vn
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YJTpQjzuqJyYBH6jZPmhJkegRu1tBKxgMb8mjB3+VvA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796053951; v=1; x=1796658751;
 b=FJHPA8VnWJ1G+TSLQMZwDgywYqmRa/wHGXuSQ/eTiycTYu5ANxH8KLC8jmgm0ASF4dbTQIEa
 LFsI6pVgGfNWqpyg0ENO6PLBZ++7fSlJ0N504Tgm3xpl7PnbflWytGHAnndk4WDKzrAh5d0VSKE
 gqcqyYpoUUf/Hm8LnraKTX2w=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b01cc7eaf47d8fd9;
	Mon, 30 Nov 2026 15:52:31 +0000
X-Mizu-Trace-ID: b01cc7eaf47d8fd9
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 15:52:28 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Oleg Nesterov <oleg@redhat.com>
CC: akpm@linux-foundation.org, brauner@kernel.org, ebiederm@xmission.com,
 linux-kernel@vger.kernel.org, thnkslprpt@gmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_1/2=5D_signal=3A_fix/simplify_=2Esi=5Fs?=
 =?US-ASCII?Q?igno_checks_in_dequeue=5Fsynchronous=5Fsignal=28=29?=
In-Reply-To: <aw1Daf3IegsNvYQn@redhat.com>
References: <aww3-2LIfZqiIWMK@redhat.com> <1B900F51-11F7-4279-BEA1-35988038FA37@linux.dev> <aw1Daf3IegsNvYQn@redhat.com>
Message-ID: <C1580D01-216F-441F-9277-162909D35066@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 30 November 2026 09:35:37 GMT, Oleg Nesterov <oleg@redhat.com> wrote:
>On 11/29, Bradley Morgan wrote:
>>
>> On 29 November 2026 14:34:35 GMT, Oleg Nesterov <oleg@redhat.com> wrote:
>> >
>> >-	/*
>> >-	 * Return the first unblocked synchronous signal in the queue.
>> >-	 */
>> >+	/* Return the first synchronous signal in the queue. */
>>
>> I may be stupid here, but why did you drop unblocked?
>
>"unblocked" was added into this comment in V1 but Eric disliked this
>https://lore.kernel.org/all/87tsmeo0cn.fsf@email.froward.int.ebiederm.org/
>
>Avi sent V2 without "unblocked" and it was acked by Eric
>https://lore.kernel.org/all/87mrs5o5kq.fsf@email.froward.int.ebiederm.org/
>but V1 was already merged.
>
>Since I agree with Eric I decided to drop unblocked.

AHH, I am dumb then, makes sense then.

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>

>
>Oleg.
>
>


--- Thanks!
