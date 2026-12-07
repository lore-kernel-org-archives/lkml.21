Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662855;
	b=HRSbw6KWARWgXMu6EyjnOCh94kbb1X7dTWEAKdcuNOFRaAfJDMnCev8tEIAxfJc5T0L7
	 z9PODc5G7FTgMEaOhE5/GW7Xk8IgP1vIxvMzDtlpg0oqpCnzA3VzqQh3wbJKTb3PBM9+e
	 51oxeLsX3o/cdyPMTGcRr8RxHKAUnhOC/5SwmePywWD7T6r3nqqkjMyFGxFUfFYtfdict
	 39u89BNqa92WuzWkIIatWZugeLArE//8cKuSMDuYoY1gZeVjIVTLKIzTGlldzBNfxVvwd
	 Vj1DoFjGyhjpaH9dWDOcEDGY7piZhXnt7Z/Wt3l/DI+8+ytth5lP1tB3cHnwDq5g33A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vipOmehxunOOiFnQYvhO1hFFcpnmJ9s+MuQ0yDs36XI=;
	b=h1oF91FHMRha8GWD9iAS4dOiI4+/aDzBDrHT2tIuIahpoIyEI019Wt5S6uY2Emj2VUy1
	 lBFUKeU0jb4PNqVHS7iELlbk9/N1o2d1Kx3LYZWJsMM0Onpg4i7IOxBR215zCDYx/Ne9V
	 aUPUbax0HgFyoI6qd7t/MEl/M8P/NRei7GsT6cChoXqnou9wg3vs+CvdZ66rcyFN7iTOw
	 +vrGxpF5CFxr52FjDJ53G0wInCHr0yqoT68yQH79c3yzfUtdpSlo4KSMfPyqnaJWvPAkn
	 PlMZalT2V7lkprS0pu+MWaif28l1Lvx8hR3KGWV0Pk9HeqmH8UO/yYKY1qCJZUwZv0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=JoDLfYM1;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E80F606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E80F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=JoDLfYM1
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5896278c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796662854; x=1797267654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vipOmehxunOOiFnQYvhO1hFFcpnmJ9s+MuQ0yDs36XI=;
        b=JoDLfYM15DBugsVDESIQQYwePqXS/O51Fjo0dTa6msnvCmTmSxRHSAVFkRkFTCh8JW
         Q/xgsVIXCRsq+DVY8+05ecw0JndROIySddDXnN59WYW0wHVQPAatE31BGhFX2btvBC+R
         pDrLwY9zRIuckK+wfH7dBNAd7jb0IkNyHTv+Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662854; x=1797267654;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vipOmehxunOOiFnQYvhO1hFFcpnmJ9s+MuQ0yDs36XI=;
        b=PfDB7bPWuKNHPuITcZ3pslIhz43sOTTaSBaTi7AgCYAkx8iZdTEXy027LTv5PyH9wA
         nlUUwxGtRcvyxvFWQzFKaTybTettseAIS+2xLijmnby/PXJs6ssR3mmLV4klAFAzCdL2
         hpmvNhhBA0ZgAushfhc+rzntJ66JmhGBS2AZVZsQ0Cl66OxvF/k/0QKlAhTIW5AtgPEX
         I3s+bXZpmf24BEfe762+ASMg+VhPkud6o6FHIi/7Dbf/X1X98UHx5X8wFpn/qgeAzvTD
         Pq5q+e9JC3NZW/ngmocSvfU11KIrFSsZsYyY94AGrETlGVEPipir4d7qN96sfLtEqkyb
         lOkw==
X-Gm-Message-State: APuU4Z/E9ZVwAEYJwRks1PPZlgfXxqVy6IxQDAKC3TDcdGo78pKcGPSg
	m6F14mu80WvH10tFrTW5epRwVvNuCNdZY5hsaFy2AOYjYpjRphtV8Cgy5Gg/js3B3dg=
X-Gm-Gg: AZFdTZdAQ/CBwGwLl6nyTUHPm2mNg5nTCDR/78xlev2ioYTMicQYXCkSI4ZWkW+K43Y
	DESwsByv7hDW1Pqd73+ixCgL7J/9OUszZioREnddubafdptcTwziZiXP3uZlERvZ8sBjS8DhQ8/
	4pspZ1wdU2+RX4lnPrWsmZvi7ieMMQNHaN3aG8U0Q3VValL1PLhXHu8P5GXIFj5tGCF9WVx5jOy
	/rzUlAdzo7zZ3Bn2Xr1m//vyO7lhd3f15v7lgYViCKteuTosLCTS2908kGtrhn3T85CxeGU2VcN
	memy7CTNAWT9VwqaKnip8CyHDq9zBXr6GJsX5YHOjCb4kLtGg4FQCk384vGeoQFXVaahoffKS+i
	Vz8UZdYoT9q8SRQ4fp6rkeyxfzKaZPZHLXrJOt1OawwlHzv4qaE2AWvvrGvJ7yCdymUM3pitRY9
	mM7k03ezeL0tFqhDaOUqBXd946yKyn0RGfKThQjsnPa7y0p3XClZLKySpgk4fmQHZckw7iCIN7I
	vsTVOe+82O6bM9IztOG8ZupUPJlmKe+fy7xVOajca1VRm1qGV34k1toKVonwJsFYK8pwn6oLjUs
	955MiPt3TqSCfTE/hBv9yI7qrPS0xMQB6Ok++3uxWtdlyrCFiYACQe+6LMzUcoKY8s33EGK7VoD
	oAGSit4M2gklWAkJvuODMd23pwRKYt6Mni3L+eNcPbjHjkvGfiKIhySRPplqtC8hF
X-Received: by 2002:a05:701b:4213:20b0:1b5:888a:a1a4 with SMTP id a92af1059eb24-1b5d70e42b3mr11348789c88.19.1796662853194;
        Mon, 07 Dec 2026 09:00:53 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646ce0fsm34132672c88.12.2026.12.07.09.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:00:50 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: do not free the base inode's attribute list with a stream
Date: Mon,  7 Dec 2026 22:30:45 +0530
Message-Id: <20261207170045.2895105-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

al_destroy() works on ni->base, and ni_clear() calls it for every
inode it clears, stream inodes included.  So evicting a stream inode
frees the attribute list of the base inode, which stays in use, and
does it without the base inode's lock.  Any failed stream lookup does
this: open("file:nosuch") sets up a stream inode, ntfs_init_ads_node()
returns -ENOENT and iget_failed() evicts it.  A reader of the list at
that moment uses freed memory.  One thread opening a missing stream
while another opened and read an existing stream of the same file got,
on a plain volume:

  BUG: KASAN: slab-use-after-free in ntfs_cmp_names+0x19d/0x270
  Read of size 2 at addr ffff88802a9770bc by task p/9427
   ntfs_cmp_names (fs/ntfs3/upcase.c:47)
   al_find_ex (fs/ntfs3/attrlist.c:225)
   ni_find_attr (fs/ntfs3/frecord.c:223)
   attr_data_get_block_locked (fs/ntfs3/attrib.c:1048)
  Freed by task 9424:
   al_destroy (fs/ntfs3/attrlist.c:34)
   ni_clear (fs/ntfs3/frecord.c:110)
   evict (fs/inode.c:829)
   ntfs_iget5_flags (fs/ntfs3/inode.c:741)

Without a reader the file loses its list: its other streams are no
longer found, and after later stream creates and a remount it showed
no streams at all.

Let al_destroy() free the list of the inode it is given; a stream
inode has none of its own.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (fs/ntfs3 identical to c3500c5ef648;
applies to next-20261204): the test above reported in 3 of 3 runs of
300 rounds before, 0 of 3 after, where the reader then succeeded in
900 of 900 rounds (8 to 24 of 300 before).  After one failed lookup a
file keeps all its streams across creates and a remount (it lost them
before).  Reproducer available on request.

 fs/ntfs3/attrlist.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/attrlist.c b/fs/ntfs3/attrlist.c
index 8710560cf294..674cf7f4b938 100644
--- a/fs/ntfs3/attrlist.c
+++ b/fs/ntfs3/attrlist.c
@@ -29,7 +29,10 @@ static inline bool al_is_valid_le(const struct ntfs_inode *ni,
 
 void al_destroy(struct ntfs_inode *ni)
 {
-	ni = ni->base;
+	/*
+	 * Not ni->base: ni_clear() calls this for stream inodes too, and the
+	 * base inode may still be using its list.
+	 */
 	run_close(&ni->attr_list.run);
 	kvfree(ni->attr_list.le);
 	ni->attr_list.le = NULL;
-- 
2.34.1

