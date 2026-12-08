Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707316;
	b=HHdRtwT0ufEesDZtnM5DaT8ZurFB6FseYqL/qNA32Ep/jnOGiklpxXGbGwzYK03wuASe
	 bW/9571OMUeDNUJx9WkI15Sa1faqis/7mo1kSVe+2Xlu4+EKTWC70BjMp/ZQQJGzECDL1
	 8qO8XqzGZ9ANfy7sI0CRz3ODeGv6IFm+BlPbpks5UvCCzUCs6eZivFpExZVD63sS+owVB
	 LfA54Qlx3/7Km6F/ApEUtv0Ag+GrHi55fW6AIKNeRUkYRICA1+Z6YmPiYuc7aO18N1vym
	 W3/Y45cTC2C1NDLHhr4zXnzqwEhxpAoyALOs6e7+RP5z3ys7JtTgmSHdQ6N8e+lxZWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fqY0OewaplfBMmFgldD8c3hSuwbh/wFg/Shl+5cgL/Q=;
	b=HFUI1UuND29q9qQJpcWI10drZgBZKIK0c61JT8xkdNpx9BkNFjoQWT5W4FM0T9AmTz0/
	 PznjsmAjQ2UprTtu9CEw9bDCgfjlcQAp2gpJzlZWVV2lEckqMqLvC7atYMRsnEMzJObvg
	 WOk15Fjftmj9f8hN39ficcdmV71deQBHqlHqF1sEj3XHlZuqPyxR12pg5BgiyRF59gtvg
	 GO9vz5rZ252Wfvr1LY5+exeltz5WSRp62DwTTXvPw+jwiPRJYUaOiZhyO+8cR1l+yJoTb
	 wwvAOX2t3zjKxtfJr4pC4CJfexjNIshF7Els8wI8HYaZhtxqet5t/c0YiDUz8ZGakjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbI0n2i5;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBEF9606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBEF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbI0n2i5
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1893612a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 21:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796707315; x=1797312115; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fqY0OewaplfBMmFgldD8c3hSuwbh/wFg/Shl+5cgL/Q=;
        b=FbI0n2i5sYy4oHcOx8J03G9GxWusk7AYs2zVOyS1ksJhb4r4DVXiWbgW8gd0K1eDoK
         g2lgfWmkIJCshyp4Qi7s1Xtsgh+HvCwvAcUe2ZpWLoAOBaJHzjM3XfC1/QniiI97GP5p
         1MzCCZIFQuNdm7w9XADpqqrf/hNuvEZxFzyOo0FobYRUc03xVy9+jhddX6b6MltkKqyn
         +RtzLi9aHr7dF/HAwRISPWxEZjPHriU276gwhvjfBcSbd33+M8fUwBYS8yqJCLTE4kKz
         XM6Nu+jAB1BL2Vsd9DwbzaTREhUiaCmpEc5tBa16m9Tr/UrmMvX2GYOFYDGv/41p8c+z
         ofZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796707315; x=1797312115;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fqY0OewaplfBMmFgldD8c3hSuwbh/wFg/Shl+5cgL/Q=;
        b=IcBn7TVtARXUIY1FwDPI6KnBmP6N2AZywTjyJ3qoe05E/xM0WVxT2MOsdaS3lRyRVY
         vw2xRldgowPjI4p2NDkvnrkA0AnI2WblFrrUGS89S8nDvYhKyG9dZRs23orjnoL3H1/z
         eWgbqBlflrJrDbXxSzSXAEJN2EZIuIN0+UnYPGRBCbBfHYFpstcblO8rYrrbc4/vHh/m
         oitXJywsfJ5qv+YOEeIDej/TQ43jKDzZKmvEq3434KT5+F0hz8jOpNre1rcsSRUst1iX
         S63+XBV0xqUOVulyFNyqJLzBXrWp80zNR6n2Y2BE9snCCULzDSRlv5PRJeRhAoRe2SzX
         RuZg==
X-Forwarded-Encrypted: i=1; AL+hErFzJth8EENOsCqIjHVBzbZ0p0wvFe/PFDKLhAOX+eDJsnpfMTiyU2ESgndQeNJxu0d5j7Vl0whY32lDVeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn6VVhxBk0ySE/ofFi7Lf100h8yXi3z6SMDQ70+4412N3USdJ0
	EJoKJehmn3EiEvkw6YWmjJaSWBLE2otAPxQGOWHbrKINh9zjPXw3cIyN
X-Gm-Gg: AZFdTZeiWk4kDMc2iGKOT9yeEho9wQDBUHEJgycEj9gJ4Y1kilqN40BtkxpbNr7MaIZ
	kJPS6ipTudz/l1e+5L29KgP7OElsrYAUrDz5N0y4lIQhF5i5vc6U/boJ2ldvLRCBAJcl1AvgSQA
	pB+5WUMDyQLMja2Ce4bzPoJmyIdqEMvJ8mcKvJWDQlEX1+MMxQZ3ig+8tJGCCvkDcb8LSG6yCNr
	simXL8B9P2DfKoKenn4EDV2FlwZ7d9gMC0Kdr8C+CwpdXc9pThC6soO9lQNeYcAfJ5SIYzK+LMk
	JLz5fIjWL53SQ6SMDriDbDyrL9i409ddCL+9k7eMp0OwLjykKzBSlGLRzHQBtX8cmJJutk/ybF3
	HTEv7xZd9SjWSQ5QQn+8OjAkel6x+wV5jMO4hMthoc08Vzh90eq3Td37TeERCemJnqlVr3aJBmG
	yYUwM9R6uTc91bktrl5HAigmKdU50VNNemVCDUNv23fWm9ICDsRh4R1tmfeT1mg3Lo6K8b9Ebzb
	gvWPkrOUXyP/j1xCglr/INVaBfTWmepRhJJfec4+HOy/TE1ZoloPb3u/d7cVWZD23NwyUlJDk80
	yHCyzja4KzQg17buFemwa5S3xZ+RwsSvicK+5eeFgHtjmczcVNUKTQ==
X-Received: by 2002:a17:90b:4ac5:b0:3b5:a3:4423 with SMTP id 98e67ed59e1d1-3b5e060695amr11036986a91.28.1796707315045;
        Mon, 07 Dec 2026 21:21:55 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd406afsm2301815a91.12.2026.12.07.21.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 21:21:54 -0800 (PST)
Date: Tue, 8 Dec 2026 14:21:49 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Xuewen Wang <wangxuewen_ky@163.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, Xuewen Wang <wangxuewen@kylinos.cn>
Subject: Re: [PATCH v7 00/31] Report NTFS metadata errors and shutdown
 through FAN_FS_ERROR
Message-ID: <axeT7QtrmO6RnY5D@hyunchul-PC02>
References: <20261204074924.3927421-1-wangxuewen_ky@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204074924.3927421-1-wangxuewen_ky@163.com>

Hi Xuenwen,

On Fri, Dec 04, 2026 at 03:48:53PM +0800, Xuewen Wang wrote:
> From: Xuewen Wang <wangxuewen@kylinos.cn>
> 
> Report NTFS metadata corruption, failed recovery and shutdown through
> FAN_FS_ERROR. File events identify the affected base file; volume events
> cover errors without a safe file reference. Preserve the volume error bit
> and errors= policy. Before SB_ACTIVE, metadata reporting helpers record
> the volume error state without queuing an event.
> 
> Use -EFSCORRUPTED (-EUCLEAN) for confirmed corruption in the updated error
> paths, both in reports and in failing NTFS operations. Preserve genuine
> I/O, allocation and unsupported-format errors. Ordinary EOF and missing
> names or streams are not corruption. Partial-I/O and best-effort
> operations retain their return semantics; independent recovery failures
> can report a different errno from the initiating operation.
> 
> Based on ntfs-next commit 660cb7022966 ("ntfs: map a read past the end
> of the runlist as a hole").
> 
> Changes in this refreshed v7:
> - Rebase onto the updated ntfs-next, preserving the upstream short-write,
>   LZNT1 input-boundary, directory-size, case-insensitive lookup and
>   named-stream locking fixes.
> - Adapt both extended-system-file checks to carry lower-level report
>   ownership. Preserve the upstream protection of $Extend metadata.
> - Report non-root directory self-references from locked named-stream
>   lookups as EUCLEAN. Keep the root self-entry and unlocked revalidation
>   from generating corruption reports.
> - Cover missing required metadata in the new data-size setter. Move
>   failed size-restoration reports to the short-write cleanup exit, and
>   avoid repeating corruption already reported below. Keep notifications
>   for other recovery failures, including ENOMEM and ENOSPC.
> - Drop six patches already merged into ntfs-next: mapping-pairs writeback
>   error propagation, cluster-free count handling, source-record removal
>   failure handling, search-context error propagation, buffered fallback
>   writeback errors, and export-parent locking. The series now contains
>   31 patches. Keep the maintainer's versions of these changes.
> - Adapt EA creation-cleanup reporting to the upstream tri-state lookup
>   code, preserving its errno diagnostics and deferring our reports until
>   after cleanup and unlocking. Reconcile the EA lookup comment.
> - Preserve upstream's system-record-only MFT mirror comparison, index
>   buffer kvfree(), and FILE_NAME flexible-array allocation changes.
> - Retain the v6 review fix for obsolete EINTR/ERESTARTSYS handling after
>   upstream commit 136760737a76 ("ntfs: don't let a fatal signal interrupt
>   metadata reads"). Keep valid signal handling for named-stream payload
>   I/O, preallocation and other interruptible data paths.
> - Retain single-report handling for inode/attribute/index loading,
>   external extent lookup, attribute-list reads, EA and reparse decoding.
>   Missing required metadata and locally detected corruption still report.
> - Avoid reporting STANDARD_INFORMATION lookup failures again from inode
>   writeback. Keep the local report for a missing required attribute,
>   preserve fsync errno and ENOMEM redirty behavior, and introduce the
>   ownership tracking in patch 17 before extending it in patch 26.
> - Leave missing MFT runlist reports to the block mapper. Base-record
>   and extent-record writeback propagate its error without repeating
>   the volume report at the inode writeback exit.
> - Avoid repeating mapping-pairs corruption at the inode writeback exit.
>   Keep the original errno, dirty-runlist state and ENOMEM retry behavior.
> - Propagate already-reported corruption through attribute-list updates and
>   avoid reporting it again after attribute writes. Preserve notifications
>   for unreported failures after metadata changes and independent recovery
>   failures. Fold these corrections into patches 13 and 14.
> - Retain the MFT writeback correction: report a failed synchronous write
>   in the lower writeback path, without repeating it at the inode writeback
>   exit. Preserve fsync errno and ENOMEM redirty behavior.
> 
> Earlier review changes retained:
> - The standalone Fixes-tagged fixes and search-context changes are now
>   upstream; they do not depend on this series' new reporting helpers.
>   Keep reporting integration for the attribute-move fix in the last patch.
> - Cover the directory lookup, index-block read and nonresident iomap
>   corruption paths identified in v3. Use ntfs_inode_base() for base-file
>   attribution and test_and_set_bit() for each shutdown transition.
> - ntfs_attr_exist() preserves lookup failures instead of reporting them
>   as absence. Preserve the inner ntfs_read_inode_mount() errno instead
>   of returning -1. Keep local reports at the affected cleanup exits.
> - Distinguish malformed or missing required EA metadata from lower-level
>   read failures, and recheck HasEA under mrec_lock in listxattr().
> - Preserve ntfs_icx_ia_ensure() errors, clear failed allocation pointers
>   before cleanup, and report missing required INDEX_ALLOCATION metadata.
>   Treat invalid child VCNs as corruption in lookup and readdir.
> 
> Series organization:
> - 1-3: remaining read/compression/readdir error propagation.
> - 4: file and volume metadata reporting helpers.
> - 5-10: boot/system metadata, logfile, runlists, iomap and compression.
> - 11-17: attribute metadata, failed updates and inode cleanup.
> - 18-23: index/directory operations, namespace recovery and exportfs.
> - 24-29: MFT, EA/ACL, named-stream and reparse/ObjectID reporting.
> - 30: atomic shutdown reporting.
> - 31: reporting integration for the upstream attribute-move fix.
> 
> Validation on the refreshed base:
> - Built NTFS with W=1 at all 31 intermediate stages and checked all 31
>   NTFS translation units with Sparse C=2, without NTFS diagnostics.
> - Passed 18 QEMU runtime cases covering normal file/namespace/stream
>   operations, corruption reports, readdir, shutdown, ustat selftests,
>   fsync/remount/data verification, O_TMPFILE, ACL inheritance and large EAs.
> - Passed 24 focused QEMU cases checking exact event counts for malformed
>   or missing inode, attribute, index, extent, EA and reparse metadata.
>   Required-metadata corruption reports once; absent streams and healthy
>   operations remain silent. These include directory self-reference checks
>   and a healthy short write with preallocated space.
> - Injected missing attributes during initialized-size and data-size
>   restoration each report EUCLEAN once. EIO, ENOMEM and ENOSPC recovery
>   failures each report once; the write retains its positive short count.
> - A single injected synchronous MFT BIO failure returns EIO from fsync
>   and reports one error. The healthy control succeeds without an event.
> - A single malformed STANDARD_INFORMATION value returns EUCLEAN from
>   fsync and reports one error. Missing required metadata still reports
>   once, and the healthy control succeeds without an event.
> - A one-shot failure of MFT block mapping returns EUCLEAN from fsync
>   with one error count; the healthy control succeeds without an event.
> - A one-shot malformed nonresident DATA attribute during mapping-pairs
>   writeback returns EUCLEAN from fsync and reports once. Missing required
>   DATA metadata still reports once; healthy buffered writes remain silent.
> - Runtime configurations enable non-strict KCSAN and lockdep. No KCSAN
>   or lockdep diagnostics were detected in the checked runtime logs.
> 
> The v7 patches are available at:
> https://github.com/liubaolin-murphy/liubaolin-ntfs/tree/main/ntfs_notify/ntfs_notify_patch_v7
> 
> Thanks to Hyunchul and Namjae for reviewing the earlier versions.
> 
> Baolin Liu (8):
>   ntfs: add filesystem metadata error reporting helpers
>   ntfs: report runlist and cluster allocation metadata errors
>   ntfs: report attribute lookup and validation errors
>   ntfs: report attribute list update and recovery failures
>   ntfs: report MFT record validation and lifecycle errors
>   ntfs: report MFT bitmap and data growth recovery failures
>   ntfs: report MFT writeback errors to fsnotify
>   ntfs: report each shutdown transition once
> 
> Dandan Wu (9):
>   ntfs: report required system file and volume metadata errors
>   ntfs: report logfile metadata and emptying errors
>   ntfs: report LZNT1 and WOF compressed stream errors
>   ntfs: report attribute resize and relocation recovery failures
>   ntfs: report incomplete attribute range updates
>   ntfs: report index validation and block I/O errors
>   ntfs: preserve and report index traversal errors
>   ntfs: report directory lookup and metadata corruption
>   ntfs: report index update and recovery failures
> 
> Xuewen Wang (14):
>   ntfs: preserve synchronous buffered read errors
>   ntfs: preserve compressed I/O preparation errors
>   ntfs: retain directory iteration state after errors
>   ntfs: report boot geometry and MFT bootstrap errors
>   ntfs: report iomap metadata corruption
>   ntfs: report attribute record update and cleanup failures
>   ntfs: report attribute conversion and mapping update failures
>   ntfs: report inode metadata and eviction cleanup errors
>   ntfs: report namespace and file recovery errors
>   ntfs: report export parent reconstruction errors
>   ntfs: report EA metadata and restoration errors
>   ntfs: report named stream metadata and recovery errors
>   ntfs: report reparse and object ID metadata errors
>   ntfs: report attribute move removal and cleanup failures
> 
>  fs/ntfs/aops.c         |  20 +-
>  fs/ntfs/attrib.c       | 754 +++++++++++++++++++++++++++++++----------
>  fs/ntfs/attrib.h       |   4 +-
>  fs/ntfs/attrlist.c     |  79 +++--
>  fs/ntfs/attrlist.h     |   4 +-
>  fs/ntfs/bitmap.c       |   2 +-
>  fs/ntfs/compress.c     |  35 +-
>  fs/ntfs/dir.c          |  97 ++++--
>  fs/ntfs/ea.c           | 163 +++++----
>  fs/ntfs/file.c         |  25 +-
>  fs/ntfs/index.c        | 356 ++++++++++++-------
>  fs/ntfs/inode.c        | 302 ++++++++++++-----
>  fs/ntfs/inode.h        |  10 +-
>  fs/ntfs/iomap.c        |  56 ++-
>  fs/ntfs/lcnalloc.c     |  17 +-
>  fs/ntfs/logfile.c      |  58 ++--
>  fs/ntfs/mft.c          | 333 +++++++++++-------
>  fs/ntfs/named_stream.c |  58 +++-
>  fs/ntfs/namei.c        | 165 ++++++---
>  fs/ntfs/object_id.c    |  50 ++-
>  fs/ntfs/reparse.c      | 114 +++++--
>  fs/ntfs/reparse.h      |   2 +-
>  fs/ntfs/runlist.c      |  23 +-
>  fs/ntfs/runlist.h      |   4 +-
>  fs/ntfs/stream.h       |   2 +-
>  fs/ntfs/super.c        | 296 +++++++++++-----
>  fs/ntfs/volume.h       |   4 +
>  fs/ntfs/wof.c          |  39 ++-
>  28 files changed, 2219 insertions(+), 853 deletions(-)
> 
> 
> base-commit: 660cb70229665c241b4ea5537491d7cd01c25ad8
> -- 
> 2.51.0
> 

Logging and reporting appears to be handled by separated calls, even
though many sites call both one after the other.

  ntfs_error(...);
  ...
  ntfs_report_file_metadata_error(...);

How about combining the two calls into a single helper that handles
the ratelimited logging, the fserror report, NVolSetErrors, and the
errors policy in one place?

-- 
Thanks,
Hyunchul
