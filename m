Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=63.250.43.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335891;
	b=kn1YFXGS18fR2p0271Kf4o8SgyJT/72NnzIi7Fp/gS8uYEOmwYQWlFMztSxxsTkS7meH
	 n/ZyIY5FWtx8U6F7PsafcMA8p71mUbCNjsbW4an9B4FueWRNcNJdQtbP3UMS7XTa0Ibwi
	 1mQGz7ECKmzblGASntzuWohxOIPtvRKeM1VvSZbIbqIim/8jYtP/idcWkJ+9nzrakj5Lp
	 gy1Gn8d/dE5c9cuiV174+8FmWlN5vlSCETsJIXntvgx1huaBIcerpID3hNKvI3fEv4E3W
	 GV2dZpc4wPORPQif138e5qFBFBK1ruaq+kVaQtviDpxL1QhLxcwJ6gYdccN/IgsmLMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335891;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=JNW98eVO4zRKGvf2pUYdByZezDrzXPMW/W/cHgHpiL0=;
	b=aw9QfZtJ64YizoEVo/6vSk5GoWOZUnm/EQzsJEDkdplAGzjPneANLzAOkd5r8AZTX18G
	 vHzKNOIFk1TAnFxp0jwJZA4U6DF+CKCsDF3YabLRvucNkQNR7m2cnqLYFLhs0HYDYYwhx
	 0cJIVF0RsRFkK8Bp5bakr+G9ykN/6xbiG8PcDdDdJbLwkFhCN9mK2JSv/WZeMVz1Fdoh9
	 ch51X626wEteGkvygNAOqEppr4DGHJFxu2MBElDzufl/kUN5Z1sQYGtDEZJH2/LrNaRnw
	 KnFX/4iLLbcw9WK9J8oPjc1a7N6yuk86hOPPttxA8xDA1U8jUG6oZGm3e0T0EkwkIMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=hVOCOTFR;
	arc=none smtp.remote-ip=63.250.43.97
Received: from out-2uec-a97.jellyfish.systems (out-2uec-a97.jellyfish.systems [63.250.43.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE15606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE15606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=hVOCOTFR
Received: from [10.18.116.108] (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jpbCN1317z6tkL;
	Tue, 15 Dec 2026 11:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797335878;
	bh=JNW98eVO4zRKGvf2pUYdByZezDrzXPMW/W/cHgHpiL0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=hVOCOTFRO8fzvo0MntNSage5PAT95ima8RN1iVJ820+n7zLx7SHURfKi3mnaQVmYF
	 BLv99K35CwluJvYIuWZ2KNVvLtz5hLJQzH1R2O1s4eyrMkyFBfd2tjfg8ZgNf21vJL
	 /Own7IGC3kB2SYTdDUc67NiTPdDBF+s99xOUF0K3wYXouSZwQ12bCIBQH7CerAgbGn
	 79yIfrRqOwNW+Z4swYhf+abgbMunQKsCmunxkL1uuCn1dmpuw03hU/Nts8IPPOBtWO
	 aG70cyRL7ZTb4/PNcytb9yK9rvVlXGWlwyuyzZNQG09JXnxK7hOcsxZRKOmThXvjpx
	 QIDs9sDOWunQA==
From: Tianyi Chen <hi@tychen.cc>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Jeff Layton <jlayton@kernel.org>, cel@kernel.org, alex.aring@gmail.com,
    viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, tytso@mit.edu,
    adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, ojaswin@linux.ibm.com,
    ritesh.list@gmail.com, yi.zhang@huawei.com, neil@brown.name,
    okorniev@redhat.com, dai.ngo@oracle.com, tom@talpey.com,
    rostedt@goodmis.org, mhiramat@kernel.org, mathieu.desnoyers@efficios.com,
    mjguzik@gmail.com, zhaogongyi@bytedance.com, hi@tychen.cc,
    linux-fsdevel@vger.kernel.org, linux-nfs@vger.kernel.org,
    linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/9] filelock: move nfsd's delegation bloom filters into file locking
In-Reply-To: <20261215081231.96219-2-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
    <20261215081231.96219-2-dennylin0707@gmail.com>
Date: Tue, 15 Dec 2026 20:57:50 +0900
Message-ID: <179733587047.496706.13511428046225938253@tychen.cc>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-Envelope-From: hi@tychen.cc

> +	return jhash_3words(lower_32_bits(inode->i_ino),
> +			    upper_32_bits(inode->i_ino),
> +			    inode->i_generation, inode->i_sb->s_dev);

I tried v5 on btrfs. Only the original got a recall, but the
snapshot copy hit deleg_blocked too. :) F_SETDELEG returned EAGAIN
on the copy and succeeded on a new file in the same snapshot.

The original and its copy share s_dev, i_ino and i_generation.
Their filehandles differ in root_objectid (256 vs 257 here).

I wonder if we can keep that distinction here.

Thanks,
Tianyi
