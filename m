Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523118;
	b=gHzlN3pc5i4sxgN1OiFirRsRM4wKkVKrPsk+0kBYi2QDIDT2pnujSG2kEgcsqjzFhu6M
	 rCv1EEIlN0ukEiI3r2GcpiaEBIkCzyi35W8yiv1ajDmxJ7iRDlOfiDHC6425UoHr0X8rC
	 pOq/P3dnhY8lW1NzIqgPiEdGkq5ds6/RJbbkeB/QxdD4XQnQV8lbcpd1WA+mc5c4T138E
	 gFUaxZ+YHgvMySHsFFyB216yvF051zHYZJ6ZnfD84VCTinbUdyGg410he2LS7+QdDOAT7
	 jTXESF5uZMrTOZZumMz/e7Ypb/qkf4+GPftOWSetbRKKksXLWP12yvl2gPhPbl67DOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O1ltyyRZYlpFise5+Ai69qU70C98PvKbAtdKuk4rx5c=;
	b=XfFNdaPBSxsOIxw5e7RrFEz/bb4qGtqLFMiG3cnc1oBPJNbGOZKLVl+VmclY+ihGrI/i
	 zQse4glUl32uMk4IB18Za2ZRmtVaZZiTsf1HjUT+Fw2U/hlMsvGLcjyO+XwEt0Mu/sRMA
	 c4SIbnylSl7/Uvg5lcAXieIRmrb12zPBZ+l3CZV1jaii+xT0gGfMuOLYYonkmQ2f/TGpn
	 WdfVEF1ZhTRW+f19Au0dqRiE6tvk7dDm/YYjw2bMBjjXhMc3EhM/9Fau2hupOk+7nptJ+
	 OCtW4Z+vGWQ0Qr67jhPzX630JxOtmID9Pz1Imjk7UbCy9PTeT356oeXYOqKwNqRMpAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UpHPkU7m;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976B8606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 976B8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UpHPkU7m
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71ec031ae62so630626eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797523117; x=1798127917; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1ltyyRZYlpFise5+Ai69qU70C98PvKbAtdKuk4rx5c=;
        b=UpHPkU7m75tXS3603JJk/+lef1uFyfmJkjbUPGuBwQXoVEOuWm690fzUJkA1ZV2Qzx
         sH9K26LkI0qcK1nfsRVWFUkXWvGEdPF5f4KdSHAkArFTApdAbLaIDEiTY42tesbeqeoV
         92JOVBOyG6JTCPnfw4Bga/3oPMsbuNTQ+CildtY6Ef8PMT5FsIl5kP82Vc1URvD7J7i5
         ZXXKJSkVeja+0DcNh13MEp60V/9WsxoNTxOkp4G2OHA187RbTEehunhFN0XfkPNbcxhb
         SSbhrNoyXxSo9OoE3DxlnOTxEQz/IH7onK6/TH6gJ/ugy36cDII3vLHVo/J4TjDh7j20
         TnLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523117; x=1798127917;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O1ltyyRZYlpFise5+Ai69qU70C98PvKbAtdKuk4rx5c=;
        b=bnOVQkin9GZ9uGuvauxDhzrDTPUpJfpqfyBv+rHoSXzw5TCRpILIlAIaxWoukFmtJ7
         bHWU2DwNWr2gKEjyYVNxMLszEDGf2nFrZu4WD9GmMYiCGqoa54hFgHC9spOEftn02LmN
         fgYjj4ka4X8lv5mp09/cd8JuV64eAKpQrXOFTuqqq1OTt6hWCrG2Wk9Tbr0Eg5soWpHd
         RES5vVXpOu7Mzg9OvDuOfh3l+Te+7SZRmbcpbZWwlLmz4KBXvu21E1NKN8+hNdVnNIIn
         EmAQOzY21mkUDQS01r6g7tWP4nPEflJucjOa1nxdcWhbsD2+GEcZe6jlQwYX+QzFF1KX
         noGg==
X-Forwarded-Encrypted: i=1; AL+hErFUkdu3RQxP/PFrdZMFWTLJQlCCB7Am5P+j/nX54IgfsTEKfL4wIQRZ4FRk+ugBlwSJGG+I54eZ5qlSolI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3tOmpeNY8MQJ11QR6KZ2fK44aTP/1E6qOifiaK8kpRqENjgKj
	iBgVej9QH666KkbZXZUi7t3Fh5X9CpqtTifPmLFiz/TOdP79L0yk00R9Zx4hVAK6BL4=
X-Gm-Gg: AZFdTZeiUCmErt/uUcbllLfQ8EY1hetgjw/KsnjLaUZM+8/wmNxIHSGWcSrIPaW7Hz0
	F/Xeso61BkB+i3rCvhdpWfUnpgA/xaCmpsliYqkj1g0cqhrLf6XDCRHlL3LjbuanG89DXoxKoku
	o4heKds87kuFaWzKMTwwQOwZtWL3WXWRd9kZRyhTinP1BVUCifO0PTqheeAxRbVyZ+MKDFywTle
	LdINbubLacYd6ZcXLG8XrY/zzDwys9OsDQYMyBx9dLeC5o92lfQxPsLfiXuTg4OmCFdgiLJRtZv
	p31E9nz/O+bY2eH8hzVpy89rekXVpVvohgDIJ2L/SBGP0cosqcYBAwgnq9SjhdcT7/ftNDnalk+
	cU+96D+sLlWzrez0zgJYnxT6mlzft8nexX9yP+hIiVh0IAM1zKHqn+qnM8kG/8JI+ihYU43Op8N
	QL28fciuZgpO69F4w6ZHb/PwcnwwduJvTo8wNT97iBWjWHvcRAVvETbs2G+n96nOEZMsntCI2Q2
	/mnyFXVViX/a6swYfy27BeuKCg2TrTjPtnApP7vzVuMf1l1PUgaGSRFEcngtaFI/jZWspGft+6P
	mzEh884wt9olXoM074eIJkg25WErALE+FT4AWk1CvH440fWpkXmR9iEWlPxKr45Hwo71R0Bd89R
	1sq858k5RNZ9JZj5u+uj6402AY5ezDnfUVvueaaxiUGanCyZL1oTgxU5u3xP1V+dveGP+
X-Received: by 2002:a05:6820:a06:b0:71e:105:c5d0 with SMTP id 006d021491bc7-725d55312b8mr1444831eaf.21.1797523117529;
        Thu, 17 Dec 2026 07:58:37 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm8385729eaf.9.2026.12.17.07.58.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 07:58:37 -0800 (PST)
Message-ID: <fdb86316-28a0-4be9-a92f-20b75eaad1d1@kernel.dk>
Date: Thu, 17 Dec 2026 08:58:35 -0700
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
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
To: Mateusz Guzik <mjguzik@gmail.com>, Christian Brauner <brauner@kernel.org>
Cc: Bradley Morgan <bradley.morgan@linux.dev>, linux-api@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oleg@redhat.com
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
 <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <20261215-eiern-banken-stark-433308821f35@brauner>
 <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 7:48 AM, Mateusz Guzik wrote:
> On Tue, Dec 15, 2026 at 08:18:34PM +0100, Christian Brauner wrote:
>> On Tue, Dec 15, 2026 at 10:19:52AM +0000, Bradley Morgan wrote:
>>> On 15 December 2026 01:49:47 GMT, Jens Axboe <axboe@kernel.dk> wrote:
>>>> So yes, I do think io_uring is the right interface for this, and your
>>>> refactoring is certainly useful for the last few io_uring optimizations.
>>>> Not strictly needed, but they do get us further.
>>
>> I don't think it has to be one or the other. Multishot waitid makes a
>> lot of sense for anything that already runs a ring.
>>
>> So I'm fine with having both. Both can easily sit on top of the same
>> code and report the same thing. IOW, the claim/finish split goes in once
>> and the system call and multishot waitid are just two ways to get at it.
>> That's how sys_waitid() and IORING_OP_WAITID work today.
>>
>>> Thank you, so so so sooo much for trying my series and deciding io_uring
>>> should be the home, I have one short question tho, what about rusage? Have
>>> you tested/accounted for that? Since it seems you've got a better rig(s)
>>> then me :)
>>
>> waitid_batch() always collects rusage for every child and there's no way
>> to turn it off. Rusage needs to be opt-in in both.
>>
>> For the system call it can just follow the model where the array size is
>> determined by userspace and we have a reasonable cap in the kernel.
> 
> I don't know if there are real programs where this helps and I'm not
> going to argue otherwise.
> 
> I'm going to argue that the first order of business is removal of read
> locking in the waitpid path and whatever further work should build on
> top of it. Note this would also help the new machinery. Worst case,
> whatever new code must make sure to not get in the way of removing said
> lock acquire.
> 
> Everyone's favourite workload of building stuff does have the following
> characteristic: first call to waitid & co after fork finds there is
> nothing to reap. If the call is blocking, the wakeup finds someone to
> reap. This can happen on all CPUs in parallel leading to quite a bit of
> contention on tasklist_lock when paired with fork and exit paths.
> 
> The first iteration which typically does not find eligible processes
> justifies taking tasklist_lock for reading. Even then, actual reaping
> requires a write lock.
> 
> While the fact that the lock is global puts a ceiling in scalability,
> the read -> write usage pattern exacerbates the problem.
> 
> I have not seriously looked into this in the Linux kernel and it may be
> there is nasty stuff making it complicated.
> 
> However, chances are decent this is solvable with a per-process (not
> task!) sequence counter updated on every reaping, reparenting and
> whatnot in lists the caller would look at. The fast path should be able
> to reliably walk the list and "consider" all threads without resorting
> to taking the tasklist_lock at all as long as the counter did not
> change.
> 
> This is my $0,03. I am not signing up to doing any work here.

Promising idea imho, I'll take a look at that.

-- 
Jens Axboe

