Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025589;
	b=30BvDzG4zMMaQuLVYjpYBDGMEMzb20iurwsVaMWWgGUI3GQm6IVYLTzt2zzyz4pwUDl3
	 yZDrlGx9NfGih65qxVy3HCF4T0QM9Q+T/K4jjAg/A/7p0k/OnRMe52FyzdO1q2sccfqcc
	 pJIFQCw3HSuqStOQ6wamHcxS7mSdL6xUgua13bPeeiiXq0CUc/9R0xM6c6TSCrMgkwLaT
	 wyCXfbQGfTaDX5agRAWWy/Nlypa9e4LaDOLAJ84c6PLdwRl8rQ2o5ECgD634RA3PVKvvq
	 p7rqgQNGtdcz7DA4x/vtl6uK7MkDDM4w8O07Nv1yg3K8KzUFwxMbuX4W3HxOzYhf7EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=CIHn442ZSbMLhWfN8MFCE7SxSG5L/4GiCbfkPZ6NSak=;
	b=Tpp5NtVw7Bb7S7Xh8jt9g+1JvB01jnYYh5q0/rAdnsWKmIZppgn00YVkdkP/QbA9boKA
	 btOkipYndjc7WSVdbFttEt5oKmw7rBJz7Spos7YzPyn3eQ+ObV/EfiYjtz3ulXNlLSPNp
	 NRVCD8vWvcF7AN4QiPnJrl9J96mqR1Nr35vATV4QPmBSP5VkwMfX2PL8IrfEoqz13XKMV
	 0shRHHqdTT9GSphEFdIxYnq6tvD8m897M2zeKzCmS3nFWIcRtvCwZkNfT+tQQJMJd9+6P
	 /DXZJ74wyAa13opGH093xhVyuvsBzd04tqhgH++5p5BJtKOkeNrBWZEPrw368VePM3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfxWQtoM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5FC606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD5FC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfxWQtoM
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4b563403c7eso2386783fac.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:59:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025588; cv=none;
        d=google.com; s=arc-20260327;
        b=CS0EWVtCi0x9WFH2MRk89N+DxtK7p4YM1wsC0znK2TwnhwbbQJ0/ApC/UoO+xvO4oD
         7PI4vTkj2/qjzwx5frYUqryAK3YERIQTaaG9gj//UHryZtcXUfZREXqo+8BDWqmBTAgw
         sOyglq+xo+8PEwB0nuuCZitAbg44pPR1MgSTs8ryivQ1sddXw78z3v6zILKDjXVfhQM2
         3pDWw8SWznavPA1DL3OuLfJNQxa4vSYngbqmcyTVgDM85CSQR+6ud01EOk3bjg1w/m1Q
         xiWBPjvzMjc5r/JP+GI2yljG07k4HHH8RoiVkBc/n244UTIzhmK9T3qlFwlwC4rWmHUF
         vOCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=CIHn442ZSbMLhWfN8MFCE7SxSG5L/4GiCbfkPZ6NSak=;
        fh=WAPFGLSQW8xJnM0qAeT5hqRMpaoecX56K3vLARnyxgQ=;
        b=FoLJv/hHnJulE0RTqQip0knxG22DC78eyOfSl3/zcPHkyXhzD4dbfLrM9TT4bcVr8h
         gKaz6zUkNH2fgN4dqB/F9t1gkP+iakL1nbDQKQ7eYK0PrNMto/VgB4mlVgXEOgoIrgv0
         3fgs4LN8Iaf1H4HD7Z6sytR1cCrU64gW/InVHJfAzsCO2F1Y5+5a7Xpj9ZoJqT9ty8YQ
         ob6fUb2nmSeNNguWhrlCwGn5TTo1w+wVzOY1kUYp4e8Bz5CIzIRExmQTphx3gJJqCZxr
         Sq24NjLnJFoymGwH728P1M9KZ9Bz8aaGhz0T6tNbA6GKjP72jCfUD/DlEQ7Gkc3yEQ6c
         GzOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025588; x=1796630388; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CIHn442ZSbMLhWfN8MFCE7SxSG5L/4GiCbfkPZ6NSak=;
        b=FfxWQtoM4am96rIJLzoXRXk+Anb3sKkSeHdHDOKGTQvz4wPxm8C8qPkYU5sPVuYpR8
         Q4P6g4gP2JgPYP0ABByhjLyVe2bHH7Lmr+nKrFDyUo/gn3ZpCj5x6TBUboOt1KWYaG/r
         WuEztdIuKNq+8ExL/3OsAyVwnH7GrJkBSLaoT5NE03xr+1+k0uyhXWhdZbWhgiilL3q9
         kwBybZtYPZ6AwqlS82lQJKV90TaJlRwTNEq3m786nRjKylkycGAv4N7jtGlT4fPBEoA0
         KbcFQlQdxfCCW8SzBmcdEmBU+8surgoPLW5tbl941OCo4d+VF1xVUAWSKi0HOAlkjdHu
         hEBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025588; x=1796630388;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CIHn442ZSbMLhWfN8MFCE7SxSG5L/4GiCbfkPZ6NSak=;
        b=TZ4jCpalur6xpaAEbtwJhu8nxbai28HdGYeqS0bGY0dfOHXmmZEKqymuzVji1tjsGD
         V4C8+BZY0pvk6wSjEFlc4s5wNb/EXB1Df0LH5C4ch59BnkEw0NX+jDIzFYdBxQynlemc
         4TM7TSOKOK3IgiDR0e3nJFx7v4J3sXT3KigYeKu5m7XHzhbMHynPenq8Xx3xjPlredQW
         86Sx7PTiwYNwN0OMckJRMZB3msXwKKTGyJqTsreot11/dKq8D5kr2NNAScLlhnEK0cjV
         dqrMA5MPgy43c+Qfbw9ItBVCPGfUqwCo+jta/W+s8tCMDz4ky7iA29KufJ7Ciif6iyzc
         BVOw==
X-Forwarded-Encrypted: i=1; AL+hErFkKJOgV3P9SIVVCw5x5ctsI6MxLv2hfsMvpnG0vzkMA1KtnwUGlki5iLafibwwvPyAYIgD+Ef2ANqHjHo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mBghqJriJpXe+mOBU9YPHXWQ5lOP8HXND6qup4zpiEqPlU+FM
	P3Z/DNOxFOEb/8zAy1a9bfYbGLXE6JaEHvJ7FNYlchPJ+euP3bEcFcYB24+QRJqbJOkP2+nBFes
	MqUfrLxWq0VxbdAhkg+s3xNX5o+yC8PHNgxZA
X-Gm-Gg: AZFdTZdIR+YfYdTlN7DWSi0Yho8VqOYU+D4YqnMT1FD6ZIzi9Nh2zP2xYlXwal4xzbJ
	0RSEQWpdmDgfi/LnDjpi5+F/ILj2IVLyEI0OOJSWqY9m1DtMpeygsATG09/1YDM2G9HJkwuXYTw
	/hD53k894FeECbSsCEFwVEiK03qsbHfPO0KJs28hDsn2UPMthghR52z8KrEdvMwAbfv+fJ3d82n
	XZghxkG81+3RZLs9B2no/dTpf+JSkbnpQLgf8gVKo0nA28hLSBVe31gG2cxnzQOSGgi/4c0A0Pk
	n1xDkYRo9sV5HjXJ4CSQ2x+3bDNb2yLkvebzYQHLPrcf0jsoZ8coST/oZ2TexDa2pvwKcaJSiBd
	1xLzgHaqUKozMCLgKFFvzOK6QPsAEqGF9+cG6qSdVP6SqYGr9HKmGd/tiNEF8qtA1lm5x
X-Received: by 2002:a05:6808:67c7:b0:4f5:98d:d1ae with SMTP id
 5614622812f47-57a0bb8d52cmr32417674b6e.55.1796025587750; Sun, 29 Nov 2026
 23:59:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Forest Huang <foresthuang3@gmail.com>
Date: Mon, 30 Nov 2026 15:59:13 +0800
X-Gm-Features: Aa3M54qfgxIKouqnt6J1WbHdos4l9NDQxgHQQRxA-GXTYk6t7G8LtnwnkubIWWY
Message-ID: <CA+_=DuRN7a5WjfXn68wqSp7fmjboaXPs+ozo45-jCDrs9fi1wQ@mail.gmail.com>
Subject: [PATCH] fs: report metadata writeback errors on later fsync
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

__writeback_single_inode() clears I_METADATA_WRITEBACK before calling
->sync_inode_metadata(), and does not restore it when the callback
fails.  The inode's I_DIRTY bits were already cleared in the same
writeback pass.  For ext2, the failed inode-table buffer has also lost
its dirty bit before the write is submitted.  A later fsync() on an
independently opened file descriptor therefore sees no dirty state, no
I_METADATA_WRITEBACK and no file-mapping error, and returns success
even though the metadata change (fchmod) was never persisted.  A
subsequent clean unmount and remount shows the old mode.

The PoC uses QEMU's blkdebug driver to fail the first write_aio to the
inode-table sector of an ext2 or no-journal ext4 image.  It compares
the first and second fsync on the same fd, an fsync on an independent
pre-opened fd, syncfs, and the on-disk mode after dropping the block
device cache and remounting.  The no-fault control persists the mode.
This is a durability correctness bug, not memory corruption or
privilege escalation.

Restore I_METADATA_WRITEBACK when the callback fails and record the
error in the file mapping with mapping_set_error().  The restored flag
makes later data-integrity fsyncs retry and re-report the failure; the
mapping error makes it visible to independent file descriptors through
file_check_and_advance_wb_err() and to syncfs() through the superblock
error.  This does not make the failed metadata write succeed; it turns
a false success into a reported EIO.


HEAD commit:    8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
git tree:       fe970b05333fb8e41da21e9e289f652abcc7cba7
source version: Linux 7.4.0-rc4
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           6.2.0, x86-64 TCG

Console output:
https://gist.githubusercontent.com/ForestHYS/a863cdcd092e9c40690a9f70a91c2216/raw/5b87bdbe82f974517847aa451f67c890c69d233c/console-output.txt
Kernel config:
https://gist.githubusercontent.com/ForestHYS/a863cdcd092e9c40690a9f70a91c2216/raw/5b87bdbe82f974517847aa451f67c890c69d233c/kernel-config.txt
PoC source (save as poc_init.c):
https://gist.githubusercontent.com/ForestHYS/a863cdcd092e9c40690a9f70a91c2216/raw/5b87bdbe82f974517847aa451f67c890c69d233c/poc.c
Fault harness (save as run.sh):
https://gist.githubusercontent.com/ForestHYS/a863cdcd092e9c40690a9f70a91c2216/raw/5b87bdbe82f974517847aa451f67c890c69d233c/run.sh
Fixed-kernel console:
https://gist.githubusercontent.com/ForestHYS/a863cdcd092e9c40690a9f70a91c2216/raw/5b87bdbe82f974517847aa451f67c890c69d233c/fixed-console-output.txt

Build the test kernel from the commit above with the attached config:

    mkdir -p build
    cp kernel-config.txt build/.config
    make O=build olddefconfig
    make O=build -j"$(nproc)" bzImage

The harness creates the ext2 and no-journal ext4 images, computes the
inode-table sector with mke2fs and debugfs, and runs QEMU with a
blkdebug write_aio fault on that sector.  Put the files in the layout
the harness expects and run it:

    mkdir -p repro poc artifacts
    cp run.sh repro/run.sh
    cp poc.c poc/poc_init.c
    CODE_REPAIR_SOURCE="$PWD/build" \
    CODE_REPAIR_ARTIFACT_DIR="$PWD/artifacts" \
        sh repro/run.sh

The harness needs qemu-system-x86_64, mke2fs and debugfs.  It runs
meta, meta_b, meta4, meta4_b, the no-fault controls, and a data-error
control.

On the unmodified ext2 image the first fsync returned EIO, the second
fsync and an independent fd's fsync returned 0, syncfs returned EIO,
and the remounted mode was 0644.

With this patch the second fsync,
the independent fd's fsync and syncfs all return EIO; the remounted
mode remains 0644 because the failed write was not retried
successfully, but the failure is no longer reported as success.  The
no-fault ext2/ext4 controls persist 0601, and the data-error control
still reports EIO on the independent fd.


Fixes: c474bc56b6d1 ("fs: Provide way for filesystem to wait for
metadata writeback")
Signed-off-by: ForestHYS <foresthuang3@gmail.com>
---

Validation: scripts/checkpatch.pl --no-tree --strict reports no errors
or warnings, and git apply --check succeeds.  The patched kernel was
built and booted; the metadata fault cases report EIO on all later
fsync/syncfs paths, and the no-fault and data-error controls pass.

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index 15260cf2a..6e62c955a 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -1886,6 +1886,10 @@ __writeback_single_inode(struct inode *inode,
struct writeback_control *wbc)
  inode_state_clear(inode, I_METADATA_WRITEBACK);
  spin_unlock(&inode->i_lock);
  err = inode->i_sb->s_op->sync_inode_metadata(inode, wbc);
+ if (err) {
+ set_inode_metadata_writeback(inode);
+ mapping_set_error(mapping, err);
+ }
  if (ret == 0)
  ret = err;
  }

Thanks,

Forest Huang
