Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509433;
	b=kpNShJVp9lUD/+E5uerbMz9mnlooGAghfo680iesa7uB9s+14AOyECXCItxuTGus/ghJ
	 Cd71EZusOsUPGRbAjsRatbsz6hJkRuDnS5bsH+C4HKFmHyBykVCluckH3sgfg/Oe5I9x1
	 yvtLd8KLe4Wdc50B9tFfmbaSkKU/YmaVHXUfQOlq1s3wMNgOw2zNCguA+tT+6QBgf+SXs
	 YoZA7MjsPYakGyQK3j8B+dgG17PU6vO8ZCkbOBhINCsOnERhsVNvVKLd+ZSSMVRYVVUl/
	 dRetroZppmBVmL8Gj8dOVLEek4YrGDTY9VhP7Qivj4lwkLAzL43DNmimrB/gFRGAiTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509433;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=d3mHncW5rvHsd+H34+mMQzM3IpD0eZv88f8wW5Ap+Hw=;
	b=Itb06jwsbdVHHh8qypyhOyU3mGwu5k5QRhJjfmG+7YfR4sJejU0tdiPBgDDlP5mgRrHl
	 aq8QR2kS+WgioA7Mz1NgAUGAmrZj0n8oYhy52O9KQhWxTaikvIZBILfsQ+0ZIXCYp89in
	 ATyDAS1kVjKhu9bkS3z1yK3Y5BVW0VC8hV23T29OOU3Gj2olCxIqS0eh5R+xY51Fv8I3o
	 NJKVm5TCcw0BznPAZhK+ikjz5VBouKjYagfH/km2zkb96g/hTxoZAQvLSnQ8FrI5sIjF+
	 4LhKbgAWDD2rovev8CQa+f6DOoD+nba9b8U92gisP5d8COhFcS+4LHYazIuTPFDV9Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=Y6mUJIzE;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB3F606A6BD
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB3F606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=Y6mUJIzE
Received: from macsyma.thunk.org (pool-173-48-116-190.bstnma.fios.verizon.net [173.48.116.190])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BT1uFex001089
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 20:56:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1798509378; bh=d3mHncW5rvHsd+H34+mMQzM3IpD0eZv88f8wW5Ap+Hw=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=Y6mUJIzEDL2IcB1uXeRymIlIC12bjSDhdr4BC2r5YnOnUWfI5BDId2tO4v0c7MCjr
	 CqyMI6Jf2v8hOM+9ZpCTJUXxW3U3FEI8PkHSfLxfG7VLYWD7+p2jNwugilYa9K2XGo
	 g8KFkCaV+uP09dUPapOTOnz2GlQUYQdzSpZNTqP7Ii1LY4SQ3o/I1+/s9nsNk3jMCq
	 wvoLtgZ8/VXkcdvv1K5re9YGVWrUfIVwi9vL5oJAtfBpq9WAZjPRr87Hcepc1Hzjmm
	 LOb48dGyVZcL+O5QsxcB+5myvh1iF7tNmdWic132zha+xauoPgZ+QPH7Aenj3Slomv
	 jDOAYhzpRURxA==
Received: by macsyma.thunk.org (Postfix, from userid 15806)
	id 31A7E305C7BB; Mon, 28 Dec 2026 20:56:15 -0500 (EST)
Date: Mon, 28 Dec 2026 20:56:15 -0500
From: "Theodore Tso" <tytso@mit.edu>
To: "Y.f Chu" <yifeichu24@gmail.com>
Cc: adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz,
        ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com,
        djwong@kernel.org, linux-ext4@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ext4: respect read-only feature during recovery
Message-ID: <azMPXsBiGlkab3aa@mit.edu>
References: <20261227085348.3001686-1-yifeichu24@gmail.com>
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
In-Reply-To: <20261227085348.3001686-1-yifeichu24@gmail.com>

On Sun, Dec 27, 2026 at 04:53:48PM -0500, Y.f Chu wrote:
> EXT4_FEATURE_RO_COMPAT_READONLY marks an image that must not be changed.
> However, ext4_feature_set_ok() currently returns success as soon as it
> sees this feature, before checking unknown RO_COMPAT features and invalid
> bigalloc geometry.  It also only sets SB_RDONLY; later mount-time code
> can temporarily clear that flag to recover the journal or clean up
> orphans.
> 
> On a writable block device, ext4 can therefore replay (including fast
> commits) or wipe the journal, process orphan inodes, or persist error
> information despite the read-only feature.  Recovery and orphan cleanup
> override SB_RDONLY for ordinary read-only mounts, so that flag alone
> cannot protect an image marked read-only.

That is by design.  In the real world (as opposed to the hallucinated
filled world of AI bots, which I'm guessing where you came up with
this?), this feature is used to create a file system that is forced to
be mounted with -o ro. which is what SB_RDONLY.  In the real world,
this will be a file system that does not have a journal that needs to
be replayed (in fact, probably doesn't have the journal enabled at
all). nor will it have any orphan files.  So the situation where a
file system with EXT4_FEATURE_RO_COMPAT_READONLY enabled is not one
that will also require journal reply nor orphans is not one that
appears in the real world.

What *does* appear in the real world is a file system that was mounted
when the system crashes or loses power, and hence, will be
inconsistent until the journal is replayed.  If the file system is
mounted read-only, we *must* replay the journal or it will not be safe
to mount the file system.  We _could_ just refuse the mount until fsck
is run on the file system, but that's not helpful. because it would
mean a root file system (which is mounted ro until fsck is run),
wouldn't be able to book.

Do you have a real world reason why this patch is needed?  Or is this
just something that some AI model dreamed up as a completely bogus
bug?

						- Ted
