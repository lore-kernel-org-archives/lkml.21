Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141372;
	b=0qCI8/lrYUkTTuxQ4wrmcBiHDKGP3KoLVWoid/eS8Im6FiCl7twblG1cw1dnlg77g8Ba
	 hx1EJOgli+Xps89Beovuj8xPcDPqD5mcKafYIbv0MiOnf95S3eW/aOFI79EKn5bfSD2xb
	 gevfKbwFgFNfJn7X36GBmlqw0wfo4D+Ru/8k+SmRHEvilfi9CyWyOUlUYHUCYKjFC3jdk
	 O1ehuweZ6wYQUw8ZQ1/rPJFVeSh6XC+A8/patI7fs5B9XDsaX9++HeTyWqky3iv3RQZ6V
	 BjF/yRz1NNKsuKbUteAw6h1OiWHTFH5eXvJBb9cCVq3i97TEXGGk/I4O8F5BcLA4ORw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MMOd9xb92tLoxvL6HAjaXaVJp7PZ8PX3kLDNd7KmqKc=;
	b=ifXtIBQYp7TeoeVcAEvQlAyNeTK1UGBo8GnGmv9zCgdxuKoycaA3J5VGqZqNR0xwkeQl
	 PEH+CIoVn7JtwFLbpo6BEqdwslMhV1sAVwvzpUEpJ5A58gBp3vp4uvMSDyjt1PB+4Mr2F
	 WUqY/bYrN7z/MFrS1cT6SZDFcza2U/mYVvlahSZRLx0KCok62K/NvR5nGzhG/9f/6ZrEU
	 um+ZDscXU1yB+AitWOV8bY3DfoVFzb0qT6QHeXiyxXyBXByZ2Ccx5k3N5lAOwFDPbveoP
	 jomQUvdKRBCSl94Z5KhZDSXtxM9kn2F97t0BRHOIzC8CfCBoNo/k8CGjNs0fuVgVt9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.cmu.edu;
	spf=pass smtp.mailfrom=andrew.cmu.edu;
	dkim=pass header.d=cs.cmu.edu header.i=@cs.cmu.edu header.a=rsa-sha256 header.s=google-2021 header.b="HdzInz/M";
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E37606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E37606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.cmu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrew.cmu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.cmu.edu header.i=@cs.cmu.edu header.a=rsa-sha256 header.s=google-2021 header.b=HdzInz/M
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93f2f2edb19so985006485a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.cmu.edu; s=google-2021; t=1796141369; x=1796746169; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MMOd9xb92tLoxvL6HAjaXaVJp7PZ8PX3kLDNd7KmqKc=;
        b=HdzInz/M8T6drG1Y3AxHPVeue+JSWJeKUg9xuUCU4KBWt0smboarftEfPXaB/PYbyT
         6+hkWVIKj+B2ioUttITnMN5Xh+WePmLvRqYSyN0vMRHlfucpps7thxJNqPDDNZGgD3ys
         m7R2J63RlErey4xkS8tjoW8TpWPmIE5XHR+Pc7wnSBE43HxllgFDYe0TMUtw4uptq6Zm
         +DaBcBhPTcRKhntoC0F8qyCgjbGkBHg4CJwr2napRSHWVNMutkGffOXK2BvpskY+DxSS
         TwwJ6H0IKEegbrTDLqmbDfAUKHtCt/6k4oFF8eq5lC1feYXfm8tO7MxATiOc+1eYpO9s
         Ao8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141369; x=1796746169;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MMOd9xb92tLoxvL6HAjaXaVJp7PZ8PX3kLDNd7KmqKc=;
        b=x6MilSgARoClHFYyWnDeJgqj+qbfgxZPfiIfgfu7O4KQJhHag07r8M6b1QIu1u/7GH
         xvE01lsCssMh8GKaCGPfWRi6fO66MwsHVNxEUMa/mNNXMakw91fTghf6cwPY6be5XRwQ
         hsfNr3+FBkzOuV1XCG9s9DAr6A1lpQKzFKy7b6qrhgeCyYsl9TO/60x74sJpyy5ylM1z
         PyPyBgZ8OGUTEoqvz//kTXFgUaAnNqSoXPiYRHsJzo/4Jy/UzMJLK9N5fqV9/9bsHrOd
         nTq6MihQoOFueJNRHs59BIN90LlLpy/y7td50cLhzFyiiD8zhK+x/ZRy4anWh+CD2JBU
         djVw==
X-Forwarded-Encrypted: i=1; AL+hErExlxPkNjCEnIKMWYk8Ws9CWdDT1LVCMbJIg8DzuraGxzhb0GfuOpxDT1BJaTRkxR2DVgwh5oA1hCvlxtU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tgyy3DpcXv92VZyuCC1uPuVk8CWt/++03s7ENJqA47+nC9UIC
	1nOJ9O332FlVTkEMLXwDKBBGj+K/wNpiRpcs+O5jUjsUdY0SoYh5GshapgtkrzDaaw==
X-Gm-Gg: AZFdTZdtyGOFUG4BlzNmi1w9NvTvUZpCkwoRSxa0KIDUsH4w2p51pUOGL33r1zB8NC8
	VD9/+U4jVXZErj8WjKJo2R0ZCr1pjxlcg3d0FYqrzd4o4bICxsqu1Rze/kUEFwvsT8jKv87GI9z
	Nr10Up11dOZ7Zs2n00qzrIyFbqgFGfttZZHecU8Q4GmBP7NVCHJKN/FBGR6Mhj1l7KarTogVe14
	dqGihZA9p952Ws4XS83ugrmwfX2ahYuP2hAH6uwuAD6dFUTLd60fgW6mP6BR2RAz6hLNm+Q7bFd
	8MpRmTCIpjk3lZcKiOkGblvwENbkmhlqn2uuiDAXqdEPF1ZVNmHQeFfvp1LONeimmvXp9mfw4HD
	9YMoRgF0lNEIhy7Mv58QBZZ2ZPj1+1ZhKK/PZdcAXoClT889GJAbLs8zMwk5Cgi8EEznlkavwe9
	a+FsklRNOAoVqElQDSWyK4ap8qMSYEjnGOvLNCPtCfyY9r6Wzzd8+j14EJQq57tdr7k1HznbPir
	LBG6uqhA6xhGnR1JCW5MSx8wOjZ1QSDqKFnrEI3z2a3+0WgqwaKUZ8jloMPk/GkhCtNJ6/xbLj/
	+J4XF5WwlygQuq06tAtyRbXllmfwgP4HzLH2xYX8pkfH44Tx
X-Received: by 2002:a05:620a:46a3:b0:93e:84e5:3c66 with SMTP id af79cd13be357-949bab0e65fmr7451719985a.40.1796141368393;
        Tue, 01 Dec 2026 08:09:28 -0800 (PST)
Received: from cs.cmu.edu (tempest.elijah.cs.cmu.edu. [128.2.210.10])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb41c105sm2887919985a.39.2026.12.01.08.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:09:27 -0800 (PST)
Date: Tue, 1 Dec 2026 11:09:17 -0500
From: Jan Harkes <jaharkes@cs.cmu.edu>
To: Konstantin Adzer <info@massivetech.ru>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>,
	Christian Schoenebeck <linux_oss@crudebyte.com>,
	David Sterba <dsterba@suse.com>,
	David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	Luis de Bethencourt <luisbg@kernel.org>,
	Salah Triki <salah.triki@gmail.com>, Chris Mason <mason@kernel.org>,
	Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>, Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Nicolas Pitre <nico@fluxnic.net>, Tyler Hicks <code@tyhicks.com>,
	Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Yue Hu <zbestahu@gmail.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>, Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, Jaegeuk Kim <jaegeuk@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>, Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Mikulas Patocka <mikulas@artax.karlin.mff.cuni.cz>,
	David Woodhouse <dwmw2@infradead.org>,
	Dave Kleikamp <shaggy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>, Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	Mike Marshall <hubcap@omnibond.com>,
	Martin Brandenburg <martin@omnibond.com>,
	Amir Goldstein <amir73il@gmail.com>, Anders Larsen <al@alarsen.net>,
	Paulo Alcantara <pc@manguebit.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Phillip Lougher <phillip@squashfs.org.uk>,
	Zhihao Cheng <chengzhihao1@huawei.com>,
	Jori Koolstra <jkoolstra@xs4all.nl>,
	Damien Le Moal <dlemoal@kernel.org>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Johannes Thumshirn <jth@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] fs: return ERR_PTR() from iget_locked() and friends
Message-ID: <20261201160025.lhxmopbtoo25pjil@cs.cmu.edu>
Mail-Followup-To: Konstantin Adzer <info@massivetech.ru>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>,
	Christian Schoenebeck <linux_oss@crudebyte.com>,
	David Sterba <dsterba@suse.com>,
	David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	Luis de Bethencourt <luisbg@kernel.org>,
	Salah Triki <salah.triki@gmail.com>, Chris Mason <mason@kernel.org>,
	Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>, Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Nicolas Pitre <nico@fluxnic.net>, Tyler Hicks <code@tyhicks.com>,
	Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Yue Hu <zbestahu@gmail.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>, Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, Jaegeuk Kim <jaegeuk@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>, Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Mikulas Patocka <mikulas@artax.karlin.mff.cuni.cz>,
	David Woodhouse <dwmw2@infradead.org>,
	Dave Kleikamp <shaggy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>, Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	Mike Marshall <hubcap@omnibond.com>,
	Martin Brandenburg <martin@omnibond.com>,
	Amir Goldstein <amir73il@gmail.com>, Anders Larsen <al@alarsen.net>,
	Paulo Alcantara <pc@manguebit.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Phillip Lougher <phillip@squashfs.org.uk>,
	Zhihao Cheng <chengzhihao1@huawei.com>,
	Jori Koolstra <jkoolstra@xs4all.nl>,
	Damien Le Moal <dlemoal@kernel.org>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Johannes Thumshirn <jth@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796132090.git.info@massivetech.ru>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796132090.git.info@massivetech.ru>

On Tue, Dec 01, 2026 at 04:34:50PM +0300, Konstantin Adzer wrote:
> iget_locked(), iget5_locked(), iget5_locked_rcu() and inode_insert5()
> return NULL for a failed allocation and also for an inode under
> creation, which find_inode() and find_inode_fast() report as -ESTALE.
> Callers read NULL as -ENOMEM. As reported in [1], open_by_handle_at() on
> ext4 then fails with ENOMEM, and nfsd returns a jukebox/DELAY error, for
> the handle of a deleted inode whose number is being reused. Following
> the discussion in [2], this series makes the helpers return ERR_PTR().
> 
> Patches 1 and 2 make fuse_iget() and hfs_iget() return ERR_PTR(), so
> that patch 3 can convert the four helpers and all their callers at once.

(I had to remove a bunch of addresses from the CC list because Google
was not allowing me to send my response to 'too many recipients'. sorry
to anyone who got excluded)

I don't like this change because this is an API used by external file
system modules and they are expecting a NULL instead of an ERR_PTR.

Jan

