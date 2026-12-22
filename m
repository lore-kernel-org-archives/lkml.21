Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979605;
	b=3phzPm4qzKEfU/xxaJXE2Sjjv0D0SMOqJ7tJUv+OZxkAFily06Oa53BY4cbV1F0Cg1Ls
	 BpXsj7Zkif4Y2njsmiVi9QgJVDhj6xAU/G3GuLSQ5pESVaKui4OHbahHGHuwEQNUPXRF3
	 Td6qsj9Kv47GsW9O5mlPKHWhRyQngCNu36+MUs6VGH9EHZq4iua9jsf3/SWBzsafzjzaj
	 F0BO2Wz9TC9RmlHZ4FB6wAS6Ua+tpvlsQ0PbQTA1NOC4f7TYOUVQEc49ctiJvnHf85QQU
	 M8AlBPb4L+uI1HE3Jyr6uV8U0jH6+GuAcvE9dfIoKIdIMxGnedXUBxVEg9DmF0xkDgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979605;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=N7Y3HnGQaVKBzXpkzxX380scXPc8uC9681vmEX/7v6Y=;
	b=wauTTOy75syb+JomtxZAKN2oJAmDEa3y8dngDGGSlHipN+jaQYQrD6mNtfB3J4/T6EkL
	 2EN9BPJHM2HlHZI+SiicYk5xA8T/Q42UfaYv+5Jul4lE8PVy5oTtSFXEzxY7IIhRWE4A1
	 LWsJKxStN0N98WisoDWrlWB9clCMuI4Z7aK5bGwdnKE3HbtHNwl5DPOhaTCdw3bHaf2yW
	 QCXsrTvM6HyEOQhS8GYVSKeqCddQITuVPJlJZhjK/Kpc8ZX2PDR7AC258cmOG043QdafV
	 4ph12F3du4rm3tWbdBx6DVa46RwnGeYwJCIe2ULXMCSSWEUDs82Cjbz7Oi/9BYVpscA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouSocV9b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E14606A33D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouSocV9b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC1F71F000DB
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797979604;
	bh=N7Y3HnGQaVKBzXpkzxX380scXPc8uC9681vmEX/7v6Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ouSocV9bcXC5K8Pch031Jvv//FcGHrHNQkNTPh3asx1sza3GYbHYIdbQPEMs/8Ef7
	 fXov1RDuxgFh6gw7tWfgQ1aQ/fSQHvq29NqflC4PycthNVaUI4nDMpCydJCpa/TeeL
	 oqVOjRqTI9K+cjeNQEnbP50HdMcgv9gzhNNykf8ymT6bA136vg4i00eD+sAPis83MI
	 COCfk9GHPzMvf2AYtGxbz+q53yspcrOf0xth5bbMyO89lDbWcNraYr9seZ0GQ5imip
	 OaxxVYhYAmvC6Khpij76zSST8BSlpp1l4Vn9nZt9InsXOxJxL8YF+cTIyqp+UyDLlo
	 DpSJZcmBQ9weQ==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c599178442fso199716866b.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:46:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH2kOPJ6h8L+rdanba0IlQ41rEsWBD3C/YC0EyG8ZH/pFXD1YFeteO0cNzcEwNpk/WQkp/nYzcrvfVEUVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJmPrM1zTA0R1T8PnJfb9CFwb1D95r3d/TmoZZKOVPkHeb5uR6
	YkvUDAAEXJg+0HJLf+FYPgjDO7ffrg1UwCMVk7T3iNykvb2r6kikrHYN20MfrMCj9ym7r7NS7OT
	Y8o4o3099qK0bsNdVYfFD9KiZWd6KF5Y=
X-Received: by 2002:a17:907:daa:b0:c51:f492:3396 with SMTP id
 a640c23a62f3a-c59ea8193c2mr254547866b.19.1797979603459; Tue, 22 Dec 2026
 14:46:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222111626.216745-1-shawnq1@163.com>
In-Reply-To: <20261222111626.216745-1-shawnq1@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 23 Dec 2026 07:46:31 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8JSQkRfMNPjgD7H4oovA+z-LgJfUAGScvviULZB6yFiw@mail.gmail.com>
X-Gm-Features: Aa3M54qLCfZTQI14-wZ8fduPuiTpzp8GaBUxc27oAcp6o_8ZsWf_Jdb2-T_UTfk
Message-ID: <CAKYAXd8JSQkRfMNPjgD7H4oovA+z-LgJfUAGScvviULZB6yFiw@mail.gmail.com>
Subject: Re: [PATCH v4] exfat: skip vendor extensions when freeing clusters
To: shaos <shawnq1@163.com>
Cc: Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, exfat@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 8:16=E2=80=AFPM shaos <shawnq1@163.com> wrote:
>
> From: Shawn Shao <shawnq1@163.com>
>
> exfat_free_benign_secondary_clusters() interprets fields in a benign
> secondary entry as a cluster number and size when AllocationPossible is
> set. A malformed Vendor Extension with AllocationPossible set is also
> classified as a benign secondary. The AllocationPossible check alone
> cannot establish that the entry contains allocation fields: a Vendor
> Extension payload does not describe a cluster allocation, but its fields
> can be interpreted as a cluster and size and clear unrelated bitmap bits
> when the entry set is removed.
>
> Return early for Vendor Extension entries in the cluster-freeing helper.
> This keeps the protection at the point that interprets the allocation
> fields and preserves the existing handling of other benign secondary
> entries.
>
> Fixes: 8258ef28001a ("exfat: handle unreconized benign secondary entries"=
)
> Signed-off-by: Shawn Shao <shawnq1@163.com>
Applied it to #dev.
Thanks!
