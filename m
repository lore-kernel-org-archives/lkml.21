Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796718684;
	b=WO20RicAxTuxfqwFAM7Y/P39D7Ijc9+3By2lcoxLoT1HlTjj0B1I3kRxuOMq+NiuvklO
	 Yht0x5h2B/79uF0NW4kSr7wFlMGGUaZ/uoEzfr2ZJ3J98OLyeH61ykoC3Z2TX1HrtNykH
	 o5pdS/eUy9ndKdqdI8pQmY2GjYMNmMIhhqoqDB7xUMTBaR39lK0XPQiH5VxkBdFIucAZK
	 z2Y2bWrg03YKjl+/v8tQGDmBfTHWe4xLAAP8w2sBfguVFur0bOAT9V6bF3djw6qvQHYXe
	 mjhf0eIKJQx3S6PExKoOY7IhsVrnCUeNqLm1TJxhzTJny5DfXFs+JHdwScTLDF0i7jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=I5p8Obh0IujC0kVPRHxZamIKhspJWV38DuOvmoGtWRk=;
	b=x3pjzd0e2WYpnm9aqxyWKLr4TcxSa43NFvxbhMM9gH0QzcKD4+Nh8LyEuGEWe0tCyXQM
	 8vIgOMV19qJkIMod5oMI2O5yisNb2qTgMCI6Xvm/x+Q8uqmv9XOb08bOf3+xqngUzlRFw
	 1p8mbkznd7jFsvFdly+8RWjBTaixNSMkEQQ/vo+wEF6Zynen9kfOMWTssXCubZaj2j71I
	 AAXv5Cqla1X4GSCVtCVYv1QbMxNZPWjdSA3sAAye692x83mG5kx6vRLLLOPGaHEn8dHAQ
	 yXo0g9wTHoYD/+vlzhnGHqsqvcA7WnCK0srA0JaZYq7sNB/CWxyZugw9V3Y9xEOL/3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="nRS/zJfK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241D8606A6B1
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 241D8606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nRS/zJfK
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so4804003a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:31:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796718681; cv=none;
        d=google.com; s=arc-20260327;
        b=seu1NZrZ3TaMVu78vGNGreS7mWNTxLAgNqpwaiH5X0v2/gKB4NTpPwTsOBESehQfc4
         jxxerKtpe33XuBnwyzmfEqUxO7Tj0Kh27IThX97tpzNhS9k8zmecI8OQ0qZCo/Z11VWH
         VGZMrvKqIBK3TmK8mGZlr0OEGzjN0bOvBJZjw3N9oLr2LT0o83hbKrtEyamH0BXj1s9X
         F8t7LryMM5eBvIaMUhb6Ku9T+xL19yI0kteD/aqd6KK2luw8MddRKJ3NdoEwQ41CQRsY
         5J2RP2Ko8d2YEhxtVWqH9SPnUE+rXJkKAYV4/4PZnKXXxR2CynbpgSboey8FyHyZKdWT
         Garg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=I5p8Obh0IujC0kVPRHxZamIKhspJWV38DuOvmoGtWRk=;
        fh=4azvh1XYg5HyhToiNhHkaW/exnTGQOZh5F2rDUEjtnI=;
        b=F8ckeQ0lLTebNvkghw4CYvM+11IJDFCdiBH/NcabFFReVefNd80fJX8xASRWTTmDPq
         z+X1GKWZDMgf95BW05bE6/DpSKi/nkX1kGpxGuThjJVh34CG+t/46YFXAf3J21xhYVpb
         TV/y+z6aDDmYiq9Z3BFAIqKvihxtBIRcZHm9rhPJFq7hr9N2hrQl5fGEu4JMh+9BsFNS
         C764BPVu/eHTvb8GGfP6oVa7rKTpzFHcgovgwVXNrlsfvILVXkL2pMPMI8zwbwfk9DKm
         nXXd4M8IJof5g1Og/O/gj90AtxlANZXZg4e6SCkWi0nMtPkM2Ipx7iQ4qQ6nSJpit/8l
         kDyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796718681; x=1797323481; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I5p8Obh0IujC0kVPRHxZamIKhspJWV38DuOvmoGtWRk=;
        b=nRS/zJfKqyfKpOP7+UzUyzPTES4RSKz36plEiqY3YFZ7O4ti08VgsaiqQrlOAZ028/
         9SRWLmvOJP14XznhzzUXoeqvgVkWuMxZLdFyso0B5eFtPkEygtDDahaSm++AXUVk/m4A
         jCnHmEIoLercC/4L1Lf5shBMyuuClwuRMpXCWD7qmUtd3I5iLaQK8t4XDjtk0X6RmM+M
         P0qKk9eEZZCZr8U+zuWtlOVEOQBsZZtbAZzBPvpOdUDNsyCglMjHAmii6oTmXEWTm0+d
         Os9xdL7SrUzZYeYafADAZl/m5G2Z1JTYM4iF0W74Mcsn0rIo9j0xntdw6kyA8HzbS9IZ
         Kx/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718681; x=1797323481;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I5p8Obh0IujC0kVPRHxZamIKhspJWV38DuOvmoGtWRk=;
        b=oEwMwhhJtzNFYEb5ppeONWPmpqhxgqoCpUkrzX0GRZ0NLR7axh0u6NG1BVtoiucBZc
         XchO/NCHjQGrx5cGu168cQdsXB/jgKAp08l87TdIZnTDOpdbFtcwGM3FppESZ3QmJ2R8
         j/O8JFYvncmC4K6Lv1TbowyF0IAcqEoxJnN7x8H0bTxPjlO2Uw4kjRtiXajhA0bSYHLc
         AgDBLHVkWEhrfsa65yWuvJ+LKl68edlpnBCX/aVEHtQQBGAn1J2mIV+CjpwbrRWlS3Sn
         zgFaRRLmMzboPcQAU5zO2SYkdz7IO7AULBhe7j6xAZAZjn8X1/ZjkLm6zHPjYLGP+YqZ
         7T/g==
X-Forwarded-Encrypted: i=1; AL+hErEWpZqSSxMZPwwzGpA9la4XRRS1PtKv1XlA3xRimgd0soeGqKJjFruvzXf3bgq+9PsHJDCXI57S/fMEOfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfvK6HNx9mivjFbSpqNNMpz09DkVF/ihK7kpA58yO3DC1klv4Z
	yqjMKTQCkHbXkzXPzBlZ0gxAQB/7dVdKG52nAiK6QUxKaCbNnM6f63EMy3uMEiRaQQoQvHMu4z6
	5FOFtlWOlzDY2n7zLkHJVFjEymVaO/PXfFLN0XAfp6Q==
X-Gm-Gg: AZFdTZfpJ+i+5BUPF2fLbr+baTPCFxNpII5HG5AZZFBxAAFAbl15PDL58NSVMP+E1nZ
	wEB6TrfxarlNGNt3WqeSH1ll2fuKOS1Lr2u57FXDbCTrvEFk4u224QBV1IzLbY4X5e5p/g0i3jX
	pNk+G7YRVG92CsEh37fAR4c70i4TAv2Bm4OLdZccd4/THfck7iGVzik30BZId23Hrat9CzC8+cY
	Zox8i6CEC9P7oA/WyWCjAzzNSyziml4pGhU/64ZrBeST2lMsmH57bWsk09IsDH4cSy6FqAonhVf
	4paPMk8eEDhTaQz6eMPfbnUsy0G7yjYgu6rO12aedYmCCiR7PKqVt7ASQlYtlxNdcfA83r7/WRR
	S0cJZ1/XpYQBjGMvKxUWK42u/rDRmJCnpb4FlZTs/xGv0RIfYH+kStosvvNr8tlMOkYAgA/RW8k
	zzMw82H1oFoMIkYhK7llnrcq+3lz0=
X-Received: by 2002:a05:6402:4505:b0:6bc:7784:9499 with SMTP id
 4fb4d7f45d1cf-6bcc1142942mr7435071a12.38.1796718681360; Tue, 08 Dec 2026
 00:31:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-ceph-drop-stale-wanted-v1-0-763882859c5f@clyso.com> <20261207134752.1539059-1-amarkuze@redhat.com>
In-Reply-To: <20261207134752.1539059-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 8 Dec 2026 09:31:10 +0100
X-Gm-Features: Aa3M54qGAYIetgp-oXhEFO6zo38xVvFGyHW9ZcH76Nts2c_85mWqs-uAqLptw84
Message-ID: <CAOJNxRJ-zHuCexaxDOw1GMhvkYO26593kRvZFHTZuy2H7w3PeQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] ceph: tell the MDS when a closed file no longer wants
 Fr or Fw
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	=?UTF-8?Q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks, you are right on both points.  I reproduced with two noshare
mounts and test-only injection.

1) With the close update delayed and a reopen for write in the
window, the MDS took the reopen first and then the older update:

  wanted pFscr -> pAsxXsxFxwb
  wanted pAsxXsxFxwb -> -

This predates the series: the delayed check after a write-close has
the same window since ceph_check_caps() stopped taking s_mutex.  v2
adds a patch that queues the cap messages of an inode one at a time
and sends the latest 'wanted', so the delayed update now carries
pAsxXsxFxwb and the MDS keeps it.

2) Confirmed too: after the failed allocation the requeued check sent
nothing, and the writer stayed at ~50 ops/s for over 75 s.  This goes
back to the original cap code.  v2 adds a patch that sets
CEPH_I_FLUSH_FORCE and requeues the inode at the front, so the update
reaches the MDS ~5 s later.

v2 also skips caps holding Fc, which removes the one extra cap
message per file v1 sent for cold reads.  Write workloads send the
same number of cap messages as before.

Thanks,
Xiubo

On Mon, 7 Dec 2026 at 14:48, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> The wanted-only update is prepared under i_ceph_lock but sent after the
> lock is dropped. A reopen can send new write wants and respond to a revoke
> before the older close update is queued. If the issue sequence has not
> changed, the MDS can then replace the new wants with the old reduction,
> so a write can wait for caps until a later update or the renewal retry.
> Please ensure an older update cannot override newer demand, including
> across revoke responses.
>
> Also, if allocating the close update fails, __prep_cap() has already
> changed mds_wanted. The requeued check can then skip the update, leaving
> the reader's old wants on the MDS and the other writer without buffered
> caps. Please keep the update retryable after allocation failure without
> losing newer wanted caps or prematurely acknowledging a revoke.
