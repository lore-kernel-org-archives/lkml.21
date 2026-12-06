Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538673;
	b=16MuLyp65vFEbqI/tFtPID6zz7/duwwbYcGpsbIgLXMajnPc1sPi0TGOmKHkaKJGnul3
	 btKMiM6QFOu+sYGBt4k1UMefYlU6pbUUiYlwc8qxE1V5truJXhkns3VqP63ZURWxw55aO
	 c8G6SQtpblmxaCouvKyuBmKaZO5JxjtrpDQsfkn7/7mw+arcJ/oP5JkT8gnmvoScNmx8v
	 2Q7sEi5+VKVETPsldfKCn4+ol4bataBMfuDCAyEHQ3amWBb8RNZv2STBPWop/I4rx0caW
	 PTpa/Fpe7eNDP1WCvBLJgK+7UOwkz0IjYJNDNx4tMHggoKT/+u30czLxCoVCJPPGiAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538673;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=krM3fVTITRcal91cQAMM3tGbJvCaUavd8X2UbasAH5w=;
	b=NMPHKoUUBmdpWJoQt/WkaH/5z/egiHZwoEXx3qTfgFKPUSIMRho7oIltJHKqTiQsBUlF
	 anGZFq6SfWgujtfDi9ndRzcMBudSmduOa3L5Z6D3X27Kk4Um4kgMTpKu0ayp1Tv1psalF
	 oSTn0VjIgYQ/CMG64cDcXr89A9sR5PkV3U4AzAVP8lIRxSpRJbc3x8MBFnsfMeaqyFQd3
	 54K4LsiAx4kSivBYO2CpAd1uCldBBipGpweAideXaIuKFYe4tupELDihKRYaLYcJRU6pV
	 Kk05EIU1BPEy1lXe7vEKmf2cffqLZW8MuOAbTJzSDISqON+SPdeLDSf935j25r5tyxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cU3QGfjS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 375AD606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 06:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cU3QGfjS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7C7C1F00A15
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 06:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796538672;
	bh=krM3fVTITRcal91cQAMM3tGbJvCaUavd8X2UbasAH5w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cU3QGfjSKKJlfSBRRxXgd4KWovJOLPwdXn1wBVuJ7Vp7tLLQHLLdT6GaoepyawyuP
	 wX8w6ievumXIJTGf7g/dQ7m1WQKj8QtP7A0T5BLq/oT/Ud9pjCXJS9znJufamLsY3c
	 MUdpY0hYvd54PnbjCyXn7W2TgbbIs3L6wnzeot5coNf9PpZUIwBDbYO1IvB5xZSBar
	 R3jqVJNHPuBNj8gyoMorfRjjR/HsZg/H8+75yKGjnt6dTWnFahtDxfn5gE2vIZKWUv
	 JMtDwq5PX7PrrFvzOBhkuK9fytP+Ncz9yVmSJJv6Wkmd2fbFB2oJFBonaeaatunFSU
	 +LshrCwwppYJA==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso2975269a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 22:31:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErENHBYnaNLG1qj8RYjuCeDRqmAlyx1krv2X3va8qha9Z1fWbMe2n2Ocrp3rcAKusXvi3yXN6Ti8gaoEu38=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyR0gpVSJc76AK0KnIpyeyXzhHtQMyEzSbjVWDzCiXYEAufgjv
	KFft6HgkkrRohrjHAVaG9IpE+HBw8xeEAr5RmLszKGgrzWoIGfQPLCyrn0U3uqXF6kNUsoDrzk8
	rlWDb6Ywc5/f7ai+auc6Puqzh4O4Yzao=
X-Received: by 2002:a05:6402:4598:b0:6b7:c9d3:f3d with SMTP id
 4fb4d7f45d1cf-6bcc0c584a0mr3856966a12.15.1796538671289; Sat, 05 Dec 2026
 22:31:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204211104.93304-1-dennylin0707@gmail.com>
In-Reply-To: <20261204211104.93304-1-dennylin0707@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 6 Dec 2026 15:30:58 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_pxKXt0a8QJxP6nrorbaO_dg_5bSePpPN5_1oNJ+fDsg@mail.gmail.com>
X-Gm-Features: Aa3M54pJZzVvdnFBD25Rm3aLKAtKHDkDlSzXi1ber7BbGcZGTfsIGhdviaZDv48
Message-ID: <CAKYAXd_pxKXt0a8QJxP6nrorbaO_dg_5bSePpPN5_1oNJ+fDsg@mail.gmail.com>
Subject: Re: [PATCH v3] ksmbd: refuse to open an append-only file for writing
 without O_APPEND
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	hyc.lee@gmail.com, lsahlber@redhat.com, icb@fastmail.org, 
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 6:11=E2=80=AFAM Hungyu Lin <dennylin0707@gmail.com> =
wrote:
>
> smb2_open() opens the file with dentry_open(), which does not go through
> may_open(). inode_permission() refuses write access to an immutable
> inode, but nothing looks at S_APPEND. A client that has write permission
> on an append-only file can open it for writing and overwrite the data
> that is already there, which open(2) on the server and nfsd do not
> allow.
>
> Refuse the open like may_open() does, when the file is opened for
> writing without O_APPEND or the create disposition asks to overwrite
> it. smb2_create_open_flags() also selects O_WRONLY or O_RDWR for
> FILE_WRITE_EA and FILE_WRITE_ATTRIBUTES, so these opens are refused
> too.
>
> An open with MAXIMUM_ALLOWED is granted the write rights that the
> permission bits or the stored DACL allow and would be refused as well.
> Leave the write rights that the client did not ask for explicitly out
> of the access granted to such an open, so that it gets a handle for
> reading, and refuse the open when no access is left. The maximal access
> returned in the MxAc create context is not changed.
>
> Directories are left alone: an append-only directory still takes new
> entries.
>
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Can you check Sashiko's review comments ?
https://sashiko.dev/#/patchset/20261204211104.93304-1-dennylin0707%40gmail.=
com
Thanks.
