Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795933930;
	b=JDUlABHfQtvDiJUBQDy/nexZ+FYCjqBJu7axTG4MVaJhbFlLlYiF7ubpdiKaL/J72eQx
	 1Jvjn3pUTQIcS0vxZTkVhZC6Y6qHXJG89elsHpCdNhiB5RP/Ez5IlUIsGeX5LlxepuZYp
	 nTTwvMYsOpps7CkFiqqcglg1Gl0hCp2W8orue1s8i9pPRiYNISQHoaMUv8rSQ7osbUV8R
	 BwYSdyT70WQyDrm9S6T0SxSJ7BA+9FQazxi/VPWsxKcR12Ac6Jd7PForETWa8TE71vSPi
	 OrClKfDey0xfxCI1triKlbLrOOx8769akGt3ZnS6ITbSh6OPE91PLboHBZD/SivSW+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795933930;
	h=DMARC-Filter:DKIM-Signature:In-Reply-To:References:Mime-Version:From:
	 Subject:Content-Transfer-Encoding:X-Original-From:User-Agent:To:
	 Reply-To:Date:Message-Id:X-Lms-Return-Path:Received:Content-Type:Cc;
	bh=49tt9cwHA+aMn0E466FM7zSk6VgZY8D45CdxsxkH2yk=;
	b=0dPOyPD/f6V1PvqqljO+NE7NhHp8y/+kx1ol+azmGNXihYoz5kHvGQWrRIP0MjVRXMyR
	 vUO754kEdloduZ4k+JD4qayMmRALCBAnHmHbUOez3Ke43hMi7VP6+7VjbiG3vL8nLQYxP
	 FKioDwPn1P6Lce7oJwZ6NSvWb3c4KAT8TKHlgcZ4pBaEierx7Q06eBzz0fZRixQbIRTtP
	 TidJZUFRzt0Q+ugqnuZxj7/tQQndnvevnT6oUf9Knvv1We0EB6NqJ9chDdXaqxzkDq8SJ
	 zggz4YDRlsIPw6iWKfo/vz9FUBpNsmB9WtNwyrFKnsKb8IEJPZFfBnpT0wKZfxFWa9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=j+WK63XH;
	arc=none smtp.remote-ip=209.127.231.54
Received: from va-2-54.ptr.blmpb.com (va-2-54.ptr.blmpb.com [209.127.231.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29830606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29830606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=j+WK63XH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1795933921;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=49tt9cwHA+aMn0E466FM7zSk6VgZY8D45CdxsxkH2yk=;
 b=j+WK63XHzlt1ltGWL7sS/2sgCwd7G+jXowMNTebpWxtkAKFmqOtdgG0xXktAUJtOAERk7W
 MVacpvgfM4hzECZcsW3gebVPeHB+yXn2nAO5uqUr/HO8lZeeeJUooQsMRLcjOn0fmeZd5w
 3YH4vuCS4RSUnJ3mhNuKb10fxgoB6SrMbJHTAbYnnJrEuYj34sCDX3XWXS9Zl/dATbCTa7
 vOWJF+moUjf8iJxITvQCiDyieZ99rYnl3FtOzHR8xm5pTcwGTylw99OWNqWgTeioCdbZDH
 CiBEuNE0wGSllZwjTRdsXObl85NxDBskcHxu0/fq3dQch5aTrxAYy0HU0ztBNw==
In-Reply-To: <20261127003231.1180197-4-mc@raidlab.org>
References: <20261127003231.1180197-1-mc@raidlab.org> <20261127003231.1180197-4-mc@raidlab.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: "yu kuai" <yukuai@fygo.io>
Subject: Re: [PATCH 3/8] md/raid1,raid10: fail writes that waited while the array failed
Content-Transfer-Encoding: quoted-printable
X-Original-From: yu kuai <yukuai@fygo.io>
User-Agent: Mozilla Thunderbird
To: "Miroslav Cimerman" <mc@raidlab.org>, "Song Liu" <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Reply-To: yukuai@fygo.io
Date: Sun, 29 Nov 2026 14:31:56 +0800
Message-Id: <a3e8546d-f540-4506-90e8-dc163ab4f7c6@fygo.io>
X-Lms-Return-Path: <lba+26b0bc6e0+fc321c+vger.kernel.org+yukuai@fygo.io>
Received: from [192.168.1.104] ([39.182.0.140]) by smtp.larksuite.com with ESMTPS; Sun, 29 Nov 2026 06:31:59 +0000
Content-Type: text/plain; charset=UTF-8
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	"NeilBrown" <neil@brown.name>, "Mariusz Tkaczyk" <mtkaczyk@kernel.org>, 
	"Kenta Akagi" <k@mgml.me>, <linux-raid@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>

Hi,

=E5=9C=A8 2026/11/27 8:32, Miroslav Cimerman =E5=86=99=E9=81=93:
> md_submit_bio() fails new writes once MD_BROKEN is set. A write that
> arrives while a failed device is being recorded passes that check and
> waits for the superblock update. If the update fails on the last
> working device, MD_BROKEN is set during the wait. The write then
> continues, reaches only the remaining device and completes with
> success. After a restart, both devices assemble as in sync, and reads
> can return the old data.
>
> Check MD_BROKEN again after the wait, and fail the write. dm-raid does
> not go through md_submit_bio(), so leave it unchanged. Large raid10
> discards go through raid10_handle_discard() and are left as they are.
>
> Fixes: 9631abdbf406 ("md: Set MD_BROKEN for RAID1 and RAID10")
> Cc: stable@vger.kernel.org

I don't think this can fix any problem thoroughly. On the one hand, array c=
an
be broken at any time, just after the new checking. On the other hand, this=
 extreme
case does not make much sense in real world, if array is broken, user data =
is already
lost for this array.

No need to add workload for stable backport for this.

> Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
> ---
>   drivers/md/raid1.c  | 12 ++++++++++++
>   drivers/md/raid10.c | 11 +++++++++++
>   2 files changed, 23 insertions(+)
>
> diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
> index 37d120a63778..88bbe81c7798 100644
> --- a/drivers/md/raid1.c
> +++ b/drivers/md/raid1.c
> @@ -1489,6 +1489,18 @@ static bool raid1_write_request(struct mddev *mdde=
v, struct bio *bio,
>  =20
>   	wait_blocked_rdev(mddev, bio);
>  =20
> +	/*
> +	 * If the array failed while this write waited, the failed device
> +	 * might not be recorded. Fail the write, as md_submit_bio() does,
> +	 * except for dm-raid.
> +	 */
> +	if (unlikely(!mddev_is_dm(mddev) &&
> +		     test_bit(MD_BROKEN, &mddev->flags))) {
> +		bio_io_error(bio);
> +		allow_barrier(conf, sector);
> +		return false;
> +	}
> +
>   	r1_bio =3D alloc_r1bio(mddev, bio);
>   	r1_bio->sectors =3D max_sectors;
>  =20
> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index a97831823c68..a38b95585e35 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -1378,6 +1378,17 @@ static bool raid10_write_request(struct mddev *mdd=
ev, struct bio *bio,
>  =20
>   	wait_blocked_dev(mddev, r10_bio);
>  =20
> +	/*
> +	 * If the array failed while this write waited, the failed device
> +	 * might not be recorded. Fail the write, as md_submit_bio() does,
> +	 * except for dm-raid.
> +	 */
> +	if (unlikely(!mddev_is_dm(mddev) &&
> +		     test_bit(MD_BROKEN, &mddev->flags))) {
> +		raid_end_bio_io(r10_bio);
> +		return false;
> +	}
> +
>   	max_sectors =3D r10_bio->sectors;
>  =20
>   	for (i =3D 0;  i < conf->copies; i++) {

--=20
Thanks,
Kuai
