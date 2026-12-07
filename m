Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644526;
	b=1nB7vGQdIozRYSl4CZAy1rPu+3pnXoBJK1u7yosRknM3b7ppW8FxBKryBHeVdqKDfhaG
	 vZEa6T1QrusG7bFAfFTw+utZRhxbFiupsE9J7LUxcD2hcKTN3Xx4m7X8sy6w55j4ISRTK
	 mT0uVFrEaadufhOkLfZmvZ/5Csbsen1RrBoqKAnrtiKM31hyXkphkluZMapr58d0c9kF/
	 fbOMW3Pdjt4Smj7HyGTOqPf3gXEBpRKa+2OgksTOmXot9V3H4HxziY55RjffaahXedYA+
	 HKtKdWnZFTsAoUGWBwXKDeBv9a4+UG5w7qkPB25baCiRfAFnx5Kjy4ZRMVxZiwhMIkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Date:Message-ID;
	bh=e5kWsMISPypO9fQjLjVU4ScBBTx7E8PyIusqL1f65XQ=;
	b=y4gCvNsKAg6+uUihBNi8YQ6Lsb6espCpA4VfuGMa1/IyiDgDlzZMs/FyO1OxzMaGerbs
	 Fwy852nmN5zIa2VUyx2YRuXq535laPlHYodzTqP4fqcqOExOt7Bhc8UWQaire9fWHVY5J
	 PtPNVEHZYWaUR7T4NTq6GLZUtLCDdNbDAVS3PfS3oz7QgA2ai/oOV7+QoHmmEG9EJ3TAu
	 TJikv9tPPkXyXV37ClDtdgqCOIRkKYC5DDkm1PoLcJ+ehJlEecBtbSbrfBS+H43cX+iB/
	 YLZUdZfTWdUZEeOrGn8LMfSci50we48lstYEcKtkZ2eruy/Cw11EFcMoiQ9suCYzJUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZCjJULU;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668CB606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 668CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZCjJULU
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f06ff94acfso21241945ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644526; x=1797249326; darn=vger.kernel.org;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e5kWsMISPypO9fQjLjVU4ScBBTx7E8PyIusqL1f65XQ=;
        b=DZCjJULUJDugU0mZCe0WSOv5o81NddlyUdk3uonWUWzrEBGQiYLmtGYXYxdwaGwYty
         uxYD39ha0zuSyhnL/xwokV/9bmmTBTBXEGldvbTap92Z/u3htSZfpD6K0ge1VzVwVsvs
         QEufuVHe9EPaEDF/ZkRIyjeuqWIC8un8JGQmBj8QMuYbUSjrKHbCJIf72DZoT2ZM/wP9
         hN2Sr1tKXmUL/NGz2/malohnrnRubu0Osq2prXKL0Kq4NhPj+EPJH+Tz8287I46Ezj2b
         zsWUPrjP7PkiUjAFKtnFvvGJKwP+DTKHYfDh08gTaKU6y8rDiAN5s4TOlFmQl/aewiXQ
         O/Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644526; x=1797249326;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5kWsMISPypO9fQjLjVU4ScBBTx7E8PyIusqL1f65XQ=;
        b=UJbdA0uyMz7u0u5ntZA23PFm0DTStDW1VzbG781q3UBHMx6457XGkngyo8x1qqJieq
         3AEk1FWuxFst+PBYCAX/ieLojwn1jDdFVq/ZV6uWvJF0mZHENO+1NSgyRVHjLwbC48yA
         os/HaNqmk1Z3Lph0YHmry2gtpBmeNLWBCM8tN2Lj4Mgr+qJ4BB84JB2KPRZx0V+07z4C
         /Yu9vDFLmFbeJOF1Sx3xg+BdeJx7Ovzy07wWV/VV3J3SyimrgEUVYZ18XowhFxAIBvc9
         w95pYJxGudcb7FkIxeNPH6fEmH1X0Xt3EvxMPIpKaJSSrKh/qdD/+akyjzrGbobC5bk/
         yWGA==
X-Forwarded-Encrypted: i=1; AL+hErHEd9TXsR881rkOkFiaA6VYYcOSyDEkJN4dNrQ1hy+kIhy/GS8e79yd7mImQHgGw2JJ+TQq9TrkbYMqZgI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSVmKcLlGsvkzN67d7nIjjyJdGYh3/E3rBZqDmbvjt/pCCsWVM
	Z2aPei8/EH8omAgGyIbGWwI4NN4NSquzJ/+umJje/Gf4XSAFPPkq4slW
X-Gm-Gg: AZFdTZcYFyw+aSnuaDb/t+BCVpqiHlbFoAWbyzYTp9aLd2yfJRe+Xfpvst6g9Mrb+J7
	ECO+f71poH3Kd9GKLUOOKh7Vl5tY6epp9nBqc3iWSJSVfHObrddgXhrbEC/uQfDhM1NuI3Urmbu
	AtYq6H/m49KyMRUkSfV1DUowa0P6qc85zsoSpvZ4Xaa5zGpzgj7tpy4EpiActOzr5UurLRZqU/W
	zYCQdL9a2apiY089+9F98xVWLXl5pOimgG9/Xh4wqCAwLOAp4BukfCHNkC4qXNjvkiaGq6MA4vM
	hTtKtqg4OtGlIphlB8+OO/fKbKf0mdT+FR+HqEFTAitLXkpD+VkV33agTl9ZE97J+wnBy2hBoJ+
	JEZf6LN1hXCc2C2057w2Zpt2bIWE78tI6lqH+q0703FzTGYJ4rJCYsec3Os25P9bS2+udtYKZWn
	yTxAN0Q9+0lMIi0+GsIScABcIM5EOM1yaBjN2b/ur2En9F6FqL8zDKaLWmOaGTVXbImLeDwSuLf
	B+Ity5JEfs1f9LcUaOayFhPE7xVEe2eD7otbQMIs8ApvoVZFMC1/jyBbfP20l6B/tpu2P94mZ7U
	xCRf11AvwSTyGT3C1MXCKQYCbi4ZEwttkqqGKjvDmqA3xrGFR4a2nbtKu4oUpuj6
X-Received: by 2002:a17:903:46cd:b0:2e9:9a19:c43 with SMTP id d9443c01a7336-2f1ba16ba0fmr91828335ad.15.1796644525566;
        Mon, 07 Dec 2026 03:55:25 -0800 (PST)
Received: from DaejunLaptop.localdomain ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm48934385ad.13.2026.12.07.03.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:55:25 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: daejun7.park@samsung.com, Chuck Lever <cel@kernel.org>,
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>,
 Tom Talpey <tom@talpey.com>, Carlos Maiolino <cem@kernel.org>,
 Amir Goldstein <amir73il@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>,
 Dave Chinner <dgc@kernel.org>, Sergey Bashirov <sergeybashirov@gmail.com>,
 Christian Brauner <brauner@kernel.org>, linux-nfs@vger.kernel.org,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] exportfs, xfs, nfsd: map a whole pNFS block layout
 in one ->map_blocks call
In-Reply-To: <20261201082114.GC26856@lst.de>
References: <20261126-xfs-nfsd-map-blocks-v2-0-6d85b1388739@samsung.com>
 <20261201082114.GC26856@lst.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 20:55:16 +0900
Message-ID: <179664451664.3.13114189307625651250@gmail.com>

On Tue, Dec 01, 2026 at 09:21:14AM +0100, Christoph Hellwig wrote:
> On Thu, Nov 26, 2026 at 10:52:24AM +0900, Daejun Park via B4 Relay wrote:
[...]
> Can you supply a git tree with all the base patches applied?  Right now
> I have a bit of a hard time getting everything together..

Sure, here it is:

  https://github.com/Daejun7Park/linux.git xfs-nfsd-map-blocks-v2

The tip is db9554c06019. It is nfsd-testing at 6f174a0eca19 with four
patches on top: the two fixes posted separately (nfsd max file size,
xfs delalloc past EOF) and v2 1/2 and 2/2. The other two fixes are
already in that nfsd-testing.

The xfs fix in this tree is the posted v1, without the changes you asked
for. I will answer your comments on 1/2 and 2/2 separately.

Best regards,
Daejun
