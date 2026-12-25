Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161685;
	b=FbB3I0iIf2VZjiapKvkZZa9WreZbXog2e+vwg0+ukRxkAN5xS7N37PdnrhfgHGd7LLD9
	 4auO+VHu5GN3EouABfp8RVUUC4py9kswp8VW7UGaAau20ZNhGxIrOuTBuvexk6kK/3geH
	 YNgBgDpqHS25hu3hGoye8/maSY8GOwNpZb3z6UD1pRHLo6uqhIQLd/65QYZVhhNDqbwDy
	 K4TWx49bCQFC3jGxui5I9ZETIKmTb2rFZdclpwb9qpM3Xo2KoHTEIgKUA6V6GtTvdnB1g
	 J50hVdeWWjZtfe18tCVygWAnY4YnW+THzNdDnzvHlbU/JAdW4q1hP6bJ6bt3WEyJwQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161685;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GSXWU8OxzHUi3P+Nfl970bJ2dXkgh4c2XzbLWoaUqb0=;
	b=bDqzsPhzXfFD9YAIWKbnRd4mKKTkUvpsHqMJBHQsZ4taUkBADaKWVJwVbdEU+S9mKUco
	 ZPIZAvsn+Eygx083zHLOez9cG9khstEE8wt8gQ9XijqTe+bSG/KdzS14vOsAjiz0WfTSX
	 gNqI/ZXU3HlqaE8c9Hvqx3793gl5F3n4C/4HKsyAhCSIaYtmORCKMbrF9zIJanAzAQiMf
	 e2MCkJTZQWky7Bj5a3BSdks0f1pU5i4Ot/UiMYd/nWbMcQykVoJn+TaH5NZOL7XYce+KD
	 YZEekGkYqib1VKFydsrtGM0z6RBCgFjsfdy5FulbytriJmafQZZ+iItbHSWx9MTLAhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkNTq6jN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEA4606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 01:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkNTq6jN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2C191F000DD
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 01:21:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798161684;
	bh=GSXWU8OxzHUi3P+Nfl970bJ2dXkgh4c2XzbLWoaUqb0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HkNTq6jNbq/Y8+cLcdW9qQiouePsbGq+OeePj313tjB0R8fIHMYFfjZe7bItlKN8t
	 NxI0oXu034H8KCzBkKQwuwgsOCWzE4lJ7rOHHIe50jQLftF9QOXA/Urhr9xFsqYIEd
	 +5w0bTnCB+VJysI4V+Px6dT1F+Wja9fOn+oevCKzy7O7druUo/NkM3lJ12tJmfpApq
	 VudY8LoCazPIqquHIqS3exkQiqj+FKSeysVj5C3LUHij9k+2me4b48jv4Oto1D9BVO
	 B9fFmK782l274d8AnP2gndqmfyzco1lm0hhSHsoo9YlpHAd3uxGy6dVOr/imvzjxad
	 sJ7qdeozGMe9A==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso455919666b.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:21:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGyPpgXJi2pW9eK7IcwRfc5S29/cbjZ+g12IZ1THxFK0BPyJuF5l4Vakz5dMgL3EaSX4/8LT8b/IRekgOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZHHQakSaDIXxlKIJGc85F3o4xwh12MrJ+sBpxc/oR+ipZPGDx
	Ls2FGSc5+9jIi7aibDX2CoJWnm4adENun0mHr4wnuZZZXDT62iiExfVOgYhVDWFB+FWEoiJSUma
	DAmVrsTYwjU/aMNVnqSvMTxrIYuWY/oo=
X-Received: by 2002:a17:907:3e02:b0:c42:5363:38dc with SMTP id
 a640c23a62f3a-c59ea8111b4mr649049066b.25.1798161683509; Thu, 24 Dec 2026
 17:21:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224103337.68840-1-zhuruofan.zrf@alibaba-inc.com>
In-Reply-To: <20261224103337.68840-1-zhuruofan.zrf@alibaba-inc.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 10:21:11 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8qRfGsQDUNOk4Ob+rXxkpLQ+bHyM5xWiTDMZZGMVU1aQ@mail.gmail.com>
X-Gm-Features: Aa3M54oTJhaWtOunArcgL1tUBJlzLR0rsvyQWsJU9pyhJQACI014a2Eo3bG-cvc
Message-ID: <CAKYAXd8qRfGsQDUNOk4Ob+rXxkpLQ+bHyM5xWiTDMZZGMVU1aQ@mail.gmail.com>
Subject: Re: [PATCH v3] ntfs: validate index entry node flags and VCN bounds
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
	Baolin Liu <liubaolin12138@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 7:33=E2=80=AFPM Ruofan Zhu <zhuzhuzhuzai@gmail.com>=
 wrote:
>
> ntfs_index_entries_inconsistent() does not verify that each entry's
> INDEX_ENTRY_NODE flag matches the index header's INDEX_NODE flag.  A
> malformed internal (INDEX_NODE / LARGE_INDEX) index root or index block
> can therefore contain a separator or INDEX_ENTRY_END entry without
> INDEX_ENTRY_NODE, and a leaf block can contain entries with
> INDEX_ENTRY_NODE set.  Paths that assume every entry in an internal
> block carries a child VCN (such as ntfs_ib_cut_tail(),
> ntfs_ih_reparent_end(), and ntfs_index_rm_node()) then read or
> overwrite the trailing 8 bytes of such entries (which may belong to
> the key or entry header) as a VCN.
>
> In addition, ntfs_index_entry_inconsistent() checks key and view-index
> data bounds against the full ie->length without accounting for the
> trailing 8-byte VCN when INDEX_ENTRY_NODE is set.  A separator entry
> whose key or data extends into its trailing VCN can have its payload
> corrupted or interpreted as a VCN, and ntfs_ie_dup_novcn() in
> ntfs_ih_takeout() strips sizeof(s64) from the entry length, leaving
> key_length or data_length exceeding the allocated entry buffer.
>
> Enforce that every entry's INDEX_ENTRY_NODE flag matches the index
> header's NODE_MASK in ntfs_index_entries_inconsistent() before VCN
> validation and the ntfs_ie_end() break, matching fs/ntfs3's
> index_hdr_check().  Also reserve sizeof(s64) for the trailing VCN in
> ntfs_index_entry_inconsistent() when INDEX_ENTRY_NODE is set so keys
> and view-index data cannot overlap the child VCN.
>
> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
> Suggested-by: Baolin Liu <liubaolin@kylinos.cn>
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
Applied it to #ntfs-next.
Baolin, Let me know if you want to add your reviewed-by tag.
Thanks.
