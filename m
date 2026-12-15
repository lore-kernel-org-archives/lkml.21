Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310215;
	b=i8oGjtpf0oZ8ujwM6I6DVL/5P4S5m9ddk4r/Kn9EgX6MaL/wFZqxnWQmg+ITTTzgM0Sn
	 Qy2UcT4e2KmL9/YpH+wUPYMXplYJBV1gyGxR9HJuIfatI9sIAd36G0zQhCYeV7a0hirqE
	 FahyReu8pjKQVXuNAFFusb8Z/aQy0hCMijy8FXctqnny2UHmMuKF50wGf5ilcuckySqo7
	 8aSzgMO3/cMz8jOVtZiYIAkWGzCWkHo6zBs+zYTgBrx54bxML+At3EbOhHK9TjtBNt9Ay
	 6f7YhtjLKkxZfnsIl0CBRcgV1oEmSapE3rGWZbOsVIGfP+jzbzMUpFBXNNe5UPD4AEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310215;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d5kGaDBcb5iR5JZA8hy3JBQIJpAaL6wx4IcdFEcTK58=;
	b=1YKdzrHQz5jaGucTP5OzZT/sWLLUTEn0UoN1/uBucSNEjGHRd6OGiiWxDKQ4Nb+X4yj9
	 +dxL2L23FQOIW499CpD46AL+3jKD/U+V+Smzd+6CMA2VwXOrY7nwavxW4eCEYjCrGZfN7
	 IpXMP+wu/R294Llhuarr6lcVBeBlZnwqMJeWgvRMt2ty51j46i0TXlUFitVSfxTJjrSyH
	 sifl0Re8NcylQu4ViVXZMNObVQfIUvfk/PCUy3CCihqr2uTdAjqwiGjAu81ONpb2p1iDr
	 fT0DDwyY/PHVp/RUusiK6iyO/y3Rh08oDb72pWqmQVaWS+6jhpQUUnrOZs6LBE5m6Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JC7AeVoW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C675C606A33F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JC7AeVoW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B00A1F00936;
	Tue, 15 Dec 2026 04:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310215;
	bh=d5kGaDBcb5iR5JZA8hy3JBQIJpAaL6wx4IcdFEcTK58=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=JC7AeVoWVOZEpAgRha2SA5q6G6Dj14w+6b0Sqk9UMpvB6KXjoKagbqnwSFOV2gpld
	 Gdr2+ibj6Sfw21hoL6cNdFSdXeg0sgvlbEeeKfiNetAmAzRykOyiytZ/yhlogQyOEX
	 tYO5VAtgHXziZWsEZhc45UJxZUgALhCQqIJ/EJe8o8R0y2Pry5KkAo4WYDb3lwHvA9
	 tdf4RqARK00h9Uesi1klE1l+P8if+CrUd4XvLIbUcj+We3DTrJqKOsRUUEwpnz92po
	 9QuKNpefiqcyRXRU9N+4wb7MxVaowMbFpjsR8Vhkar8l8N0dnpfExKbyhmq+FIMD7D
	 23NzGbDqZZdqA==
Message-ID: <7c2758e3-1e93-4d75-ba48-e1aef711f055@kernel.org>
Date: Tue, 15 Dec 2026 12:50:12 +0800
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
Cc: chao@kernel.org,
 "linux-f2fs-devel@lists.sourceforge.net"
 <linux-f2fs-devel@lists.sourceforge.net>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Jinyoung Choi <j-young.choi@samsung.com>
Subject: Re: [PATCH] f2fs: do not discard valid segments with
 discard_unit=section
To: keosung.park@samsung.com, "jaegeuk@kernel.org" <jaegeuk@kernel.org>
References: <CGME20261012070155epcms2p12175ed226bd55689c386338460be6d9d@epcms2p1>
 <20261012070155epcms2p12175ed226bd55689c386338460be6d9d@epcms2p1>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261012070155epcms2p12175ed226bd55689c386338460be6d9d@epcms2p1>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/12/26 15:01, Keoseong Park wrote:
> With discard_unit=section, f2fs_clear_prefree_segments() widens a run
> of prefree segments to section boundaries, but only LFS mode checks the
> sections for valid blocks afterwards. In adaptive mode with large
> sections the widened range is discarded as it is, including segments
> that are still valid, and their data is lost.
> 
> Check each section whenever the range was widened over large sections.
> 
> Testcase:
> - mkfs.f2fs -f -s 2 /dev/vda
> - mount -o discard,discard_unit=section /dev/vda /mnt/f2fs
> - for i in 0 1 2 3 4 5; do
>       dd if=/dev/urandom of=/mnt/f2fs/k$i bs=2M count=1 conv=fsync; done
> - rm /mnt/f2fs/k0 /mnt/f2fs/k2 /mnt/f2fs/k4; sync
> - umount /mnt/f2fs
> - mount -o discard,discard_unit=section /dev/vda /mnt/f2fs
> 
> Before, k1, k3 and k5 are lost after the remount, or the umount hits
> the f2fs_bug_on() in __check_sit_bitmap() with CONFIG_F2FS_CHECK_FS.
> After, they are intact.
> 

Cc: stable@vger.kernel.org

> Fixes: 4f993264fe29 ("f2fs: introduce discard_unit mount option")
> Signed-off-by: Keoseong Park <keosung.park@samsung.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
