Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625010;
	b=iVLLmWZpxm6UHMlGU5it+9VHijp7t3H/gc4FbD6ZEKbIf6Nz6BKF19xmV1HXuTczACcu
	 ecM2r1ADgPM6DAk0hqNtftS/sIyivvhvrhQLc4PZoDu1a8GtnfgbPPpaM5jzaqlvM3jKg
	 ujFOWXGk2dOzDlciodsc1w7FJl9XLssYIOgTn7rA8F/AHFa4dhjcCxTZqnJOLFMs07+e+
	 IGV4BUemeYU0bfr3VxbfgK6s3yNjU1sUZwzJ6AE4UrTBbkdvdepjetQ4qoZaCdO4xHqe7
	 i3Y2aPTWQvbF+HgOQRsLUwa4C4boat1UoiaqrkQQGLxpd7Pi1mHWXb9er3sxWCdj+Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625010;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=nOEBSM30kdaCB9CEdgGiU1IOWs0jlLtNab5nRmBZ4g8=;
	b=DYGcueZckOyNH208nARQeyVIyfbwma3wiIz2r29O3zEBxw46DLK3iORHFGbdb04CSkqV
	 K61JZvUfhbTiua7u4n6Txqr50OC9qzH17IQSyxJNItGUlBNDquqYFcwOB0+ZG47epQfkF
	 vRYb+bwbD2G79tM7Cv6gIEsCyN238lEUE4/wJKcVR8U6o+Xjle3xb/Nc0p/wkakD5xlG9
	 o/u/phAEGVU0T12b0ZHqpX0kJBXVprpkVt/e1PtC95OsTBeQlEgy229/tAE5s1W34N2qx
	 l0ivTBD2fWqWqfOY0j+9OM4MxdCBckmXj14g6VDifPtP3M6HpFf8IgIOQmQLgTSvpoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIFlqdG3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946CB606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIFlqdG3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE6731F000D9;
	Fri, 18 Dec 2026 20:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625010;
	bh=nOEBSM30kdaCB9CEdgGiU1IOWs0jlLtNab5nRmBZ4g8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=NIFlqdG30chmY6L0AsxGe8S8q9amNfxPl8AIrEojBDCx9S3S+0wXKumgtdxjLaWeS
	 FlHBWV2O2RnUwN9ccCxsYDAsLjRCbC+Eo7edJ6QDhsXrPbLVH6FB/r2PlkJHOEtlEV
	 y/z1Hi81FwQiV9LBpXbexSX6Ufz2mWzduwOaOMqnP9N6DgNvQDDwHff12ry3Nljeby
	 Xk5B7OsaKQ8OOggz8msDGCnz6ZkhiaU7Yqn+JOKKstGZxgqmuB8sNaZOdb0fEV1h/C
	 BoBjOLf6dlburwMq+Sc7/MP/sATH/No0REp2mcED8ikyaNTiKQmsLA7krCIJ8v/urv
	 6mSLzskws7bGQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 5956BF40068;
	Fri, 18 Dec 2026 15:16:49 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 18 Dec 2026 15:16:49 -0500
X-ME-Sender: <xms:sZQla6bPzmi92r9RqT5SYaT7W3Q0ZbK3oMApOx5B8uovrds61gMFJw>
    <xme:sZQla4NhNKuJvBox5pI9qOzXMW6mlBjM5hqFiOSbQsdkSWusgYpslFPgk_K5nfYNz
    FWoqM1E7NJEDUxtXT4cr1Xx3SvAG8Iz49ByI9ksLm1VKWtsEfcZQvm2>
X-ME-Proxy-Cause: dmFkZTE1wKzUBTlzIac5i/3+Ga8JdJ37ZClwxTCOftHaJi2pk4Qi8EKJQKxzwTtvrN82PO
    8Kg45XzPfjF3Jwl373M5loFfcgRg3VNa3dd2EiOQK8myzIlR5RBkJRLI5pYSwyfUl6p+6w
    0yVT0/5X5qsrLINtuuV5zDtU1MbR4cdt+TztrYvPbSTEpoahQFtREsRC1SApzZTO+Jkiq4
    fH57jDCCtBD51jRvJy0/40oaqit3xA9A0i/oJmJDBY0l8FY3If5ujo/QPhcA/sIW0gvPAM
    7eSrtLX+bBCbzo+FnpvIbmGndMqei+9uhc9mo0YmhGHyb+ac8ItkHU0B/XFqsYJ5jJ1Msp
    VWHfLdPoArDJGho48QhV23PgENSYi40SSku7HXlapHWPKkAd7QJAJDAchJFssqFqpH7sPI
    CctW9t2CaxyOrVHesuwMQ4xtuT+XBXMBmplAsRdn8V5Ee+wex2v4SRTIEusJYQn8SG+nU2
    Q806URoIOYWWqoPE5ZjgiY6l7idUA70FrfoOSJ4RRCzQHA8DpRMo0tIx77dj64Qlsswh4H
    zEBH4MGve0hH6S81UJPuxcXQ/QyXtgHaZ0h4O8HgSRXnvRA78DY6aEY6kdP2SgXP/ol/Oa
    qLvMW6u9PaEC2SXj43X12kGCTErNgyC++cqhn+6xpyUH6zhB5lMrEJbDQZ/Q
X-ME-Proxy: <xmx:sZQlay5_SGbBMA6Q6oyN8c-zq0zfZBmj4Akaks3kCcACts7bmTeg9A>
    <xmx:sZQla4dhVUlmT3UyFFd5bkeQZV3vYf_cSt5mdb5F1m7Qu4QKJ9YAsA>
    <xmx:sZQla14JFF3g7aHEdbVfpYIrPC8hXhzrcxW0h7EKvE8tKz6C-CpDtA>
    <xmx:sZQla19yD_kx8mUoge6iOaJ3XQnoGQZq0JqSLhAF-DawRYKA-VdQkQ>
    <xmx:sZQla3HkBhpEdoepZ5OchHHW-YduDaPZTDUScH3O4bVFWzSCZU3qDFYw>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 3C1B2780070; Fri, 18 Dec 2026 15:16:49 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A-cN2e-OV7sJ
Date: Fri, 18 Dec 2026 15:16:28 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Shuah Khan" <shuah@kernel.org>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Message-Id: <65296be9-0ab3-41ad-8127-1bbde6c49778@slotpi15m67>
In-Reply-To: <20261218-delegts-wt-v4-6-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
 <20261218-delegts-wt-v4-6-850eb03f1667@kernel.org>
Subject: Re: [PATCH v4 06/13] nfsd: stop cancelled COPYs after dropping nfsd_mutex
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

> diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
> --- a/fs/nfsd/nfs4proc.c
> +++ b/fs/nfsd/nfs4proc.c

> -					list_move(&copy->copies, &to_cancel);
> +					list_move(&copy->copies, to_stop);

Once the unlock drops nfsd_mutex, can force_expire_client() destroy a
client whose copy is still on to_stop? nfsd4_shutdown_copy() does not
find that copy on async_copies, so a CB_OFFLOAD queued after
nfsd4_shutdown_callback() can drop the last client reference and call
destroy_workqueue() from a work item on that same cl_callback_wq.


> diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
> --- a/fs/nfsd/nfsctl.c
> +++ b/fs/nfsd/nfsctl.c

>  	mutex_unlock(&nn->nfsd_mutex);
> +	nfsd4_stop_copies(netns(file), &copies);

Can a second unlock of the same filesystem now return 0 while the first
unlock is still in nfsd4_stop_copies()? The second unlock finds nothing
on async_copies and does not check stopping_async_copies, but the copy
threads can still hold files open on that filesystem.


-- 
Chuck Lever
