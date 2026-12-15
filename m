Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377529;
	b=tLjwwTIOLMd6rvfCmqgTKqZIdWBhQPRcQ019HS9uSGOfQci8q0XqskI4IAl2kAUM1s2i
	 Y53eFUhMr4FuZS1h5OmZOdotl/4cCTqiVoX1uPOdbOli3+vs1SUYdIiMHLpU6EiUsxAoW
	 m5DePieiwoUB44ZJuRAaDD3vdzBhB/zp9qsvJVWLP7cjWIrj0lW36TA0v1tns06ktIcbX
	 nozGmeetreqEM47514ZRIKOFDnDslyn7L+oAnewIyLj0VEZsZ01xuH+IqD7YGnQE11XSE
	 rZMNDNdhIWOyn9LaEGp9DLmM/WQS4D+1c1yULBdD3nGigDrapVupYUfxQ6j7BRp29ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uidmqZJvZVxLtWKEHgthlGb9iukzIHsX9V7qu4BVaB8=;
	b=W34j0s1lhGL5r3KYetvOFjOhtSIVbi5xKjPYpipPbmHMa8iB6GNAO1c0Lz11ePCLfUmA
	 hDtb9U09WPrIvmw5R68HG9z36zQKmwjM0orfASC0JP3Ezk361AT5xO2/FmXbyhSZh1c0s
	 RFi8K2f6dNMgayyUUlj1TEwDsqVxR6tbyRaBzEWzO78pGs2veGuj2kEJqefir9GsXBI62
	 dc2haUojFEtfPE1jHjd5PtzJyIUotl40Zd1GZAFYg17ulLlvu5A5BVePnXUxJTl4rTVM8
	 SVNF9HDJ5bP6Cqjiz6ogmniSZfjMaRxaFnxr3A5VyK1LTWItPmX1/5ZhNrOAXgE3QKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Kn++bKKu;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62082606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62082606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Kn++bKKu
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1326989c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797377528; x=1797982328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uidmqZJvZVxLtWKEHgthlGb9iukzIHsX9V7qu4BVaB8=;
        b=Kn++bKKujRm1C5caVKddANnAZ/KoEFrp/0P19BDLNyMUEbq/jk8zVX/z/FnKjoYuC3
         9IaT4Q6D1hnhrqPxfg0QiZeaw2ikKKz1Xvek1m9JOVr7tAautgdw1T+fxeg33Vc64JM3
         LU8ecCZmFDFCBQw21PYHtdQ3f/tj+0YRUjaHpSU0xLWJ6YyGg3IYWz2mpGKzyJtCaeEt
         Su+3ceKLoR9PmnnUjr7F5h8fWpnc50BqcOK+nJvD1OjV5q35cJgmlL0rjnMX7mI4VPSl
         UFhTHL+ERTjASiKfwVSi00V1ygwd/YFtEHpbV3KoFdjCZ11mvbR4kp3FtGqRKu1wmHuY
         SMIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377528; x=1797982328;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uidmqZJvZVxLtWKEHgthlGb9iukzIHsX9V7qu4BVaB8=;
        b=xC+PipGlA7TcTNwQ1MiF6zB1YsxIHcezbw8v//seDo5iNFte7nNfPpnp+xCUshgFbi
         YqG76UwNoTUHBHyAv2Dw4GWRp7GqFBBhV8eAJ3LiWqpYQUN+4MyjQo3cSNBofneEQHB9
         5JCgIMdMH7suPB9ZZndTqIG8EYCZ4aqH3azYs2He9jEFlMFLvFKvceGZ8obyON0ZtcfS
         Djw8ZW7b0LGhrnaw6TIdYnergE0bSJTU8b8YXSNb+xoraVuEGj3QoVXuSDr+gTaiVowZ
         YH59yu7NA0LsBelib8dmRSWi+bRwVD6qRSD72xTuXUZTgOFbfJ7HdLuzAfEmn6pw0bBa
         Ilmg==
X-Forwarded-Encrypted: i=1; AL+hErEz5Z4+cNodNxEJthtVm6cKt8Bfw3r9+KsZLiVscl1gBxf6rFFIG7YZ/9bBbZo8y4IuyDEfqMPBGeqCH/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+1tXBmQ3uRJ47Aecf0PQVJ+53dA45NCKJLYKeTPROFijbwXaa
	4LMRtjRhTLUzP/zQkO2ILSxMJRqwJEi325wXIScbrtfi7rGQBdfJ6DVP3p5cqEydb0M=
X-Gm-Gg: AZFdTZesjjalaPiu/jQf7p0GE47EQiHvrRZfuLzi41Hfs5dZidaHM17Cmt7am2Aemgx
	vLJHtoGQzFaDGexR6z7NrshlHVYaVJmV7BsHrxF9caZWKmxUCTyeDOOMZOAlo1was/lP6PstLw9
	f3ir4Vnjx9Ut7vT3dGUroaDt7isqUimWfIVdT5dRv1VdTnScdjBbu1Tahql2929xWq15xMPVhbe
	aMImI5ux0TRrrnK/yp8mYuZx6ygtON9FQuvhNg8pqwuKYEjFom4FV1paLjbofHd/5asimO4wASy
	PgmrtPzJSbqD30sOiQfVdOqPOCLA6y7ptCuzwPd/MeAr3K0kt/s9XMRg0rDDub+9+86IfKH39r/
	+qT128OafmBTQ8YZBlMB8gFW4nkBZBRL8pO+j1BrwqX0h58r+1pV8BWFnpbyr4b+2w0iSCgUe13
	mf0w4y9l7VUnhKlup7fRK+piAG/nGRMmz9qzsgl8HJgxa2KRjg6v54touVjlO+ysgu8A5Aa14DM
	0KLscC1Ya6ARqAYzNliuLo5TQ6LHSvxCWwrTTaQfQyjIawu8Lt/XRfpqi3sYTQQChB6M6un7aQL
	5GKlC11x2nGzKuQzlUOQvcK21XrnHyzUy11UVUsTEoUauFeSmPeUDWJItirm6y4l3fQpm2lZFvX
	vZKLTK8YEzOkfCMkYbMEYWJlYEkWLjdgsWYnMp+mV57e8gRDU
X-Received: by 2002:a05:7300:478f:b0:386:bc40:1508 with SMTP id 5a478bee46e88-38a57668e92mr321126eec.14.1797377528352;
        Tue, 15 Dec 2026 15:32:08 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a64d9dsm7684889eec.23.2026.12.15.15.32.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 15:32:07 -0800 (PST)
Message-ID: <be04a081-d2ef-41f3-add1-0ac63097f20b@kernel.dk>
Date: Tue, 15 Dec 2026 16:32:06 -0700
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
To: dahankzter@gmail.com
Cc: io-uring@vger.kernel.org, brauner@kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209-cfr-rfc-v3-1-5384314fa09b@gmail.com>
Subject: Re: [PATCH v3] io_uring: add support for copy_file_range
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261209-cfr-rfc-v3-1-5384314fa09b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

Applied to axboe/for-next (f99d7b73ddac). io_uring/ builds clean with
W=1, checkpatch --strict is clean. Verdict: has issues - the one point
from my v2 review is unchanged (length clamp vs links), the rest of v3
looks correct.

v3 does what you asked for on the list: f_pos is not read or written
any more, and negative offsets (including -1) get -EINVAL in prep. The
two questions you answered (short copy breaks a link, audit_skip) are
as you answered them. The clamp point below only went to you in the v2
review, it was not raised on the list, so the author has not seen it.

[PATCH v3] io_uring: add support for copy_file_range

> +	sp->len = min_t(u32, READ_ONCE(sqe->len), MAX_RW_COUNT);
[ ... ]
> +	ret = vfs_copy_file_range(in, sp->off_in, out, sp->off_out, sp->len, 0);
[ ... ]
> +done:
> +	if (ret != sp->len)
> +		req_set_fail(req);

Should the comparison be against the length userspace passed, rather
than the clamped one? As it stands a request for more than
MAX_RW_COUNT that copies MAX_RW_COUNT bytes is not marked failed, and
an IOSQE_IO_LINK chain carries on after a copy that was short of
sqe->len. That is the case you described on the list as "links need
to rely on full completion to not break the chain".

Confirmed by test, same result as on v2: 3G source, sqe->len =
0xfffff000, the CQE is 0x7ffff000 and the linked nop completes with 0
instead of -ECANCELED ("3G sparse" line of each section in
cfr-test.log). Read/write and splice compare against the unclamped
length. The commit message says "(clamped)", so it is deliberate, but
it becomes ABI once merged. Keeping sqe->len in sp->len and clamping
only the argument would make it behave like the others:

	ret = vfs_copy_file_range(in, sp->off_in, out, sp->off_out,
				  min_t(u64, sp->len, MAX_RW_COUNT), 0);

Not blocking:

> The length is clamped to MAX_RW_COUNT, as the CQE result is 32 bits and
> ->copy_file_range() and ->remap_file_range() may otherwise return more
> than INT_MAX.

Only ->copy_file_range() can. vfs_copy_file_range() already clamps
len to MAX_RW_COUNT when the output file has no ->copy_file_range(),
which is the only case where ->remap_file_range() is called. The
clamp in the patch is still needed for the ->copy_file_range() case.

There is still no liburing test or man page posted for the new
opcode; the notes say they follow once this lands.

What I checked and found fine:

- Offsets: sqe->off and sqe->splice_off_in are rejected if negative
  before anything is set up, so nothing needs undoing. -1 is not a
  "use f_pos" value any more, which differs from splice with the same
  SQE layout; the commit message says so.
- Unused SQE fields: addr3, __pad2[0] and buf_index are rejected in
  prep, ioprio by io_init_req() as the opdef doesn't set .ioprio.
- Fixed input file: the rsrc node is taken under the submit lock and
  dropped via io_splice_cleanup(), as for splice/tee.
- Restart codes don't reach userspace: io_issue_sqe() fixes up
  cqe.res via io_req_fail_on_error() for IOU_COMPLETE.
- Efficiency: nothing on the submit or completion fast path changes,
  struct io_splice and the opdef structs don't grow. Always io-wq, as
  you noted on the list.
- The two commits the changelog cites (33e97a6c6080, 1e035297ffda)
  exist and say what it claims. Sign-off has a real name.

Runtime: KASAN + PROVE_LOCKING kernel in vng, tmpfs, XFS (reflink) and
btrfs. cfr-test.c is the v2 test adapted to v3: each case goes through
the syscall and through the new opcode on fresh files, with normal and
with fixed files. Results match the syscall for all non-negative
offsets (short and zero copies at EOF, len 0, wrong open modes,
O_APPEND, huge offsets, cross-fs, pipes, same-file overlap,
RLIMIT_FSIZE, bad flags and fds); -1, -2 and LLONG_MIN offsets give
-EINVAL and a broken link; f_pos of both files is unchanged after
every ring op, also when it was non-zero beforehand. New in this run:
a 768M byte copy (unaligned, so no reflink) is stopped by
IORING_OP_ASYNC_CANCEL within 50ms and completes with a short positive
count, and a ring closed with such a copy in flight exits right away.
No splats in dmesg.

Attachments: cfr-test.c (the test, links against liburing),
cfr-test.log (its output from the guest).

-- 
Jens Axboe


