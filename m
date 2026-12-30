Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655065;
	b=JkWP50I6QzAit6jrft9LmGZS9GJDkX8KtbgDCErKbUiK1ELjyGeZHjAq+q5rB5YrDv5R
	 GB8nJkkHYl88cVKSxtLqQV60RfRoKk10DL+Qc8y7+AVcKaOF/Nze8oCpdoMjuWZn7vTP1
	 6/SuNd8uQewddBxiLSM1ONpAlp9JM6OAdMIjzS+qxwjVLUFolUY4QRx3z2bKWSUgf/1/3
	 tOdXQiwuvebczVEUlr9jd8PqyPC8TCRGedhzUZbqVCQoDYFXjQk0OMh/Rt7qmJvO5byrh
	 Hc7uVPkK6t9vT7oj4qbqzrkB5yg9MKfECukEUct85LxGEzgQB9aKAyAT7Qu2SBKJ35A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655065;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=B8pbWSwQStx4Z4vSVD0f0SEoIGRwZuPyjIv8hC+r0Mw=;
	b=NdX4pW9GAFb2BX5KLzogIAaexy1+z/PANEM65RptG/c4xZJeX+45aWfQ+AvUnK7sovXL
	 F05b+o0P9IV4ENlEHrbplQiJfk+vFtGxmp0oeqG6MGN7Yq/ytdmhcPUc8lR16lzsAjAyK
	 6G4yTYLTCL6+YYYxdUSzVNY/nNLWhKhRFHeNWttsrbEOZ7HE5gXaamR5nYZ6g9BmD0sCQ
	 Jce41X5VnC+qmo+h8swuWblMjDKIidgRcjCa2F76d7t+l9qZxryv4eFyPeSJRmi++Orzr
	 4tzO/jWgd4qPaBNrAANDz2W8VgAaUTWx+EXMYa4HjXztWit5C/PeX2TZG62qJOQRQNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z/J/Tnw8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C51606A31F;
	Wed, 30 Dec 2026 18:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/J/Tnw8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD1901F000C2;
	Wed, 30 Dec 2026 18:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655065;
	bh=B8pbWSwQStx4Z4vSVD0f0SEoIGRwZuPyjIv8hC+r0Mw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z/J/Tnw8IwUoyQ0rTWIbwOfxJq6b8lPH5VjGn7DeE7rv+/Y/MeaSc8ThhebZPTect
	 S4b/N2pgv+01rftDlJEPtL9oc5LlfOTSvOiONPhcuBb0arFaJd4rhyu6Jhoh3SejzP
	 qQKdtF8E2Vd7Lqzy0Vy+u/2TwOs3yapSjQ/QR7mIBE7ojOrKJvp2pbmBixuFUwN0+F
	 PfsSWa8W3brPggPXQDbsixbY1Z6e+/SiAOhMjgXeteQEf8REW9iru3uqdyLNKJykks
	 BIx+HYNiS2K074qcnrQqMbl4XqBWzmzL1Fa/EQQnQPdsR8IouG3WZvan2IvJz9UVMP
	 uys8b95VoySyw==
From: Jakub Kicinski <kuba@kernel.org>
To: justiceupholdyqm@gmail.com
Cc: Jakub Kicinski <kuba@kernel.org>,
	andrew@lunn.ch,
	f.fainelli@gmail.com,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lukeh@padl.com
Subject: Re: [PATCH net-next v5] net: dsa: mv88e6xxx: size ATU snapshot buffer and region by num_macs
Date: Wed, 30 Dec 2026 10:24:23 -0800
Message-ID: <20261230182423.2820032-1-kuba@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <179819473969.28596.9228144768098135270@gmail.com>
References: <179819473969.28596.9228144768098135270@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
---
net: dsa: mv88e6xxx: size ATU snapshot buffer and region by num_macs

This commit sizes the ATU devlink region and its snapshot buffer with
mv88e6xxx_num_macs() instead of mv88e6xxx_num_databases(), because the ATU can
hold more entries than there are forwarding databases.

> The ATU devlink region and its snapshot buffer are both sized by the
> number of forwarding databases, but the ATU can hold up to
> mv88e6xxx_num_macs() entries (which is 8192 on the 6352 series).

[Severity: Low]
This isn't a bug in the code, but could the commit message state what goes
wrong as a result of the size mismatch?

In the old code, mv88e6xxx_region_atu_snapshot_fid() in
drivers/net/dsa/mv88e6xxx/devlink.c writes past the end of the kzalloc'd table
when "devlink region new" is run on the atu region with more than
num_databases valid entries present.

The notes below the --- line describe it differently:

> so a region access beyond the FDB count walks past the allocation.

Is that description accurate? devlink_nl_region_read_dumpit() in
net/devlink/region.c clamps reads to the region size:

	if (end_offset > region->size)
		end_offset = region->size;

The old region size matched the old allocation, so reads stayed in bounds. The
out-of-bounds access is a heap write during snapshot creation.

Could the changelog also list the affected chips? The gap is larger than on
the 6352 for 88E6095, 88E6131 and 88E6185 (256 databases, 8192 MACs) and for
88E6141 and 88E6341 (256 databases, 2048 MACs).

It may also be worth mentioning that the region size visible to userspace
changes.

> diff --git a/drivers/net/dsa/mv88e6xxx/devlink.c b/drivers/net/dsa/mv88e6xxx/devlink.c
> index 124f9865a99fc..add181133bd7a 100644
> --- a/drivers/net/dsa/mv88e6xxx/devlink.c
> +++ b/drivers/net/dsa/mv88e6xxx/devlink.c
> @@ -380,7 +380,7 @@ static int mv88e6xxx_region_atu_snapshot(struct devlink *dl,
>  	int fid = -1, err = 0, count = 0;
>  
>  	table = kzalloc_objs(struct mv88e6xxx_devlink_atu_entry,
> -			     mv88e6xxx_num_databases(chip));
> +			     mv88e6xxx_num_macs(chip));
>  	if (!table)
>  		return -ENOMEM;

[Severity: High]
What happens here on chips that never set .num_macs?

mv88e6xxx_num_macs() in drivers/net/dsa/mv88e6xxx/chip.h returns
chip->info->num_macs with no fallback. These entries in mv88e6xxx_table[] in
drivers/net/dsa/mv88e6xxx/chip.c set .num_databases but not .num_macs, so the
helper returns 0 for them:

    88E6020, 88E6071, 88E6191X, 88E6193X,
    88E6220, 88E6250, 88E6290, 88E6393X

On those chips the allocation becomes kzalloc(0), which returns ZERO_SIZE_PTR,
and the !table check doesn't catch that.

When "devlink region new <dev>/atu" is run, can this then oops on the first
valid ATU entry?

mv88e6xxx_region_atu_snapshot()
  mv88e6xxx_region_atu_snapshot_fid()
    table[*count].fid = fid;    <-- write through ZERO_SIZE_PTR

The ATU is not expected to be empty at that point, since mv88e6xxx_setup()
calls mv88e6xxx_broadcast_setup(chip, 0), which loads a static broadcast entry
into MV88E6XXX_FID_BRIDGED. That FID is set in the fid_bitmap walked by the
snapshot. The fault would happen with reg_lock held.

mv88e6xxx_setup_devlink_regions_global() uses the same helper, so the atu
region is also registered with size 0 on these chips.

Before this patch these chips had room for 64 or 4096 entries, so this looks
like a regression. Could .num_macs be filled in for every table entry before
or together with this change, and could the region be refused when num_macs is
0?

[Severity: High]
Is num_macs a sufficient bound for the loop that fills this buffer?

mv88e6xxx_region_atu_snapshot_fid() in drivers/net/dsa/mv88e6xxx/devlink.c
never compares *count with the number of allocated entries, and
mv88e6xxx_region_atu_snapshot() doesn't pass that limit down:

	do {
		err = mv88e6xxx_g1_atu_getnext(chip, fid, &addr);
		...
		table[*count].atu_45 = atu_45;
		(*count)++;
	} while (!is_broadcast_ether_addr(addr.mac));

Each iteration is a separate GET_NEXT_DB operation on the live ATU, and count
accumulates across all FIDs. The reg_lock serialises register access by the
driver, but nothing in the snapshot code pauses hardware learning or ageing.

If the ATU is close to full, can this sequence push *count past num_macs?

    - an entry is read and counted
    - that entry ages out during the walk
    - its slot is reused by a higher MAC in the same FID, or by an address in
      a later FID
    - the walk reaches the new entry and counts the slot again

Each extra entry would write 12 bytes past the end of the table, 6 of which
are a MAC address that can be learned from the network.

The exact hardware replacement policy was not verified, nor whether the
.num_macs values match the real ATU sizes. On 88E6123 and 88E6161 this patch
reduces the buffer from 4096 to 1024 entries, so those chips depend on
.num_macs being correct.

Could the capacity be passed to mv88e6xxx_region_atu_snapshot_fid() so that it
stops, or returns an error, when *count reaches it? That would also prevent
the write in the num_macs == 0 case above.

[Severity: Low]
Would a kvzalloc-based allocation be a better fit in
mv88e6xxx_region_atu_snapshot() now that the buffer is larger?

struct mv88e6xxx_devlink_atu_entry is 12 bytes, so kzalloc_objs() now asks for
this much physically contiguous memory:

    8192 MACs:   96 KiB
    16384 MACs: 192 KiB

The previous maximum was 48 KiB. If memory is fragmented when
"devlink region new <dev>/atu" is run, the allocation can fail with a page
allocation warning and the command returns -ENOMEM.

The buffer is only accessed by the CPU, so it doesn't need to be contiguous.
If the allocator is changed, the kfree(table) on the error path in
mv88e6xxx_region_atu_snapshot() and the .destructor in
mv88e6xxx_region_atu_ops would both need to become kvfree.

[ ... ]
-- 
pw-bot: cr
