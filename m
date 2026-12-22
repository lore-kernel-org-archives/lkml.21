Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903478;
	b=2XJYIzmD1Pesq74ONQZMmvvm0OS/92nuz/Ne2W5qCfTOowMSWY31mLkQRTEJO0rFAPf+
	 fJmDCKFffe0k1CAdDvP4yVzKYMJFfGVaLmB0w/ZNWZWVknFzARCXva3xs6r7ON05f2f78
	 Z/jpwh/wauiO/yfF1jVA9R5S2UajstqFlzI7yoif1NI4+77Dc2MxueSeUC+0kJmIS9jxo
	 tu6yyRC9/F7X0wlsU0rLuU3TILrZm0iWgKx7mjp3CtPJU0O6yljGkSOsnEi3dQ8x/cWG9
	 83jPbGvgooQIZCQQ/gHeiJCUD1ZwnE3ay4cgVVk5iHYpY0C9hNkQ/Wi5KpOTgNSIHFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dl9S8amPPx4d/4vyaMAEUAOWPL+TUprZlQJZiFCf9lg=;
	b=pPJqQ6DlcM2PoFDi/I2QlCtjfsHX1JOMqAUeU9ef9aa5M4nHiKYsFOslI2WmwHH+RQ50
	 ab91JeguWX7PdSVCXSVKDZv4TiIsqLBcesvzR+8dp2Do4m5lcYF3eR68Tgr8iR4zu0BLd
	 W7cK2xXXLj01lJqla7Im5RRZUNKbNu24hvnF7rOIXsk26SNgD3Wd1uzrJ99TMRQvoJ4ym
	 1Zz4ngwQmnimLvqEF7JNRgtOSeezqPGpjGLBlm7DW86+T/NP0wPfcy+l0Qw8f77ZHP/wG
	 Afehp6ghUL7I0+wvdVy+YxeJHwhgSBk++uJHIkji4WzyoGPUPiHyL7KXweAt7ils4zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxgmon16;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26096606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26096606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxgmon16
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b7839816d1so550872c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797903477; x=1798508277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dl9S8amPPx4d/4vyaMAEUAOWPL+TUprZlQJZiFCf9lg=;
        b=bxgmon163KM5WTj5y7WcVfQCtllPEYeVBEIYlaQcYD1DfqKu7N/kcL3a3rZnkV3Roi
         yOAivIsdK3dIKv9KpsdjALBApwXKvdjIkjF8ajxY+MFZs4yAEIClrFncNfb7GqiYqYOh
         YTcGFQVZdmVKKT636xWFJwlb+vTLtN/1pf2MBvEGynyC78K/9x6YrgJx9D9pqx9/FWQ6
         5n2iRGAqwWo1O+PFEIqvGYEzlM26OOEYoq7wz31T6uVKLJape0XCmABJLRJRSx6M2gFc
         COF3wLVfmWbWaU3vup0BBPOLdAiuz9dVd7woGE5UaepVpWfTbICoR8XrIfWG8bH5S/Cu
         lBGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797903477; x=1798508277;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dl9S8amPPx4d/4vyaMAEUAOWPL+TUprZlQJZiFCf9lg=;
        b=mE+wshwZn9Q63FelTUKnTuh2P4wDWjhrV4jo32PYTl6Mirb4bKoH2iCHzIiEjXOlRq
         RLx2VrGfkc5x0ZcpVkMnP6Pf7cpwP8WIaQ3qSvJpsaZlYN9YrcwM6gC+fEuhFcwdc18f
         inarzgRC4TXG+ioT9Gjc52ByEo9515G9HJq6WdlJv2aeiu47sQIowzVl3Wmr8Xe7wZLl
         fmIzbHky9JbZjlIgwibiUDMX7CX9ucI5qDtCfbxThPcD0ff9ZPntf/HUhlZEjASwGWS8
         y5yhnG5ChN4LYMLzdeT0/dHc+O6w0BTDxFXpwyJcLeg6e+ajC4jwWf9nL+fy/jzFUdPB
         kv8A==
X-Forwarded-Encrypted: i=1; AL+hErH11xSesDtKUUA5HYmumCkQLBTDr7IZUE9k3cvWkUGhUIXHw1oBsel6G37ryHSh6io3XyT//MdnWgW3XAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHro16yNMF5KkQo2solXuabZ9O7eLIU6oA94ttX1wd/MVKtNUa
	B/uQHkdU8RBWg5iaRuWE3SiIS9j7c1cKefdqTSoTKGnJPaE3mvu/e2si
X-Gm-Gg: AZFdTZcCEpxBhWBtbe1GoE1CsHudkN9RfvqGp3BCb8qKzxRvN8oKAgm8/rj4XTISvfd
	4bsxEUQEfFsSeX25a9cV/H6EuDTtWQvZCF23ql5bgCIQWRs2IadjhkEN4RqmF8YAQ9KA9luQUsY
	16g8Vu8JmFb971Fvp/JMQ+IMUJIqz1KEXTFthXtt9qHm/VLmdo/yMfeCWAdmDSuFCCzdpoWLbEB
	vDAzzaFOyzUjh1g01mtWu1AHLbVLCHTSbisriFvxPkyT20TMgrK3U0y+q/3FBERKFDZa1OymbYI
	9YcD0iZzHlip7gLjKyQ5Amh0nEiYaMzw/mzGPWhMLUJK3WjVG+PTkuVtK9yq0pbvobel/vxOcJb
	4di67xfHM2SepPZGRchvuUkN9afNz0JCmr99Ohn6FniEJUDDPag79FKRalXEaqv0QzK/OEoI6lE
	qOFXGRc2bCmvuMQAYQIM4f3kIjB0Z44/QMmhgt1maBulkTSHzdleehghkMPHvmXBgUI0Rq/t6se
	2ev74oAgMcxNwRwv/pLwmGZG5V1073G8hxNYfzz3MRRO68KxraXkOdSsYIewk6L98jH1Hfbta4R
	zXMrJ7Nrkjba1U2TXo3efcHU1XSeVmUJo7ZK2O2TN6L9
X-Received: by 2002:a05:701a:cc41:10b0:1b6:2e32:f5d9 with SMTP id a92af1059eb24-1c9b96d1e31mr428038c88.30.1797903476992;
        Mon, 21 Dec 2026 17:37:56 -0800 (PST)
Received: from ksxx.zopyr.us ([23.122.133.223])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm31477970c88.8.2026.12.21.17.37.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:37:56 -0800 (PST)
From: Yufei Pan <discodization@gmail.com>
X-Google-Original-From: Yufei Pan <pan@zopyr.us>
To: jaegeuk@kernel.org,
	chao@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: f2fs: a checkpoint inside symlink(2) leaves a symlink with no target after a power cut
Date: Mon, 21 Dec 2026 17:37:52 -0800
Message-ID: <20261221173748.1248029.f2fs-symlink@zopyr.us>
X-Mailer: git-send-email 2.47.3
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

A checkpoint that runs while f2fs_symlink() is between adding the entry
and writing the target commits the new symlink without its target. If
the power goes before the next checkpoint, the symlink is left with
i_size 0, or with i_size set and no data. lstat() shows it, and
readlink() fails with ENOENT (by the code, with EUCLEAN for an encrypted
link; only unencrypted links were run). fsck.f2fs 1.16.0 did not flag
the two such links kept for the check (see "fsck.f2fs" below).

Affected versions: reproduced on the f2fs tree's dev branch at
772e8b2754c2 ("f2fs: fix LFS remount failure with ipu_policy=NOCACHE",
on v7.4-rc1); f2fs_symlink() has the same code in mainline at
426c963dc351 (7.4-rc7 by its Makefile). First seen in November on a
distribution kernel based on 7.0.14. By the code's history, the target
has been written after the entry, outside its lock, since f2fs was
merged in v3.8; older kernels were not tested.

Where: fs/f2fs/namei.c, f2fs_symlink(). The entry and the inode are
added under f2fs_lock_op(), the lock is dropped, and only then do
fscrypt_encrypt_symlink(), page_symlink() and
filemap_write_and_wait_range() write the target. A checkpoint in
between commits the entry and the inode as they are at that moment. The
caller cannot close the window: it is inside one system call, and it
has no descriptor of the link to fsync.

Conditions: any f2fs mount. A checkpoint inside that window (sync(2),
syncfs(2), an fsync that needs a checkpoint, a background or GC
checkpoint), then, before the next checkpoint, a power cut or anything
that stops writes the same way (F2FS_IOC_SHUTDOWN, a dm device suspended
with --noflush). In the runs, 38-byte targets (inline) came back with
i_size 0, and 4000-byte targets with i_size 0 or with i_size set and no
data. Other lengths were not cut-tested; by the code, every target that
fits inline (up to 3488 bytes on a default image) takes the first route
and every longer one the second. On a noinline_data mount every target
takes that longer route; the reproducer was not run on such a mount.

Reproducer: the script at the end, run as root in a VM. It makes a
256 MiB loop image with plain mkfs.f2fs, loops symlink() in one thread
and syncfs() in another, stops the filesystem with "f2fs_io shutdown 2"
(F2FS_GOING_DOWN_NOSYNC), mounts it again and reads back every link that
survived the cut. In a 16-vCPU x86_64 KVM guest, images on tmpfs,
kernels built from the dev branch above with CONFIG_PROVE_LOCKING:

  target      kernel          copies x time  cuts    links found  no target
  38 bytes    without patch   8 x 360 s      114125  23256        1203
  38 bytes    with patch      8 x 360 s      103203  25054        0
  4000 bytes  without patch   6 x 150 s       40672   8973        2009
  4000 bytes  with patch      6 x 150 s       38447   7640        1639

A typical hit: "cut 15: e1: size 0, readlink: FileNotFoundError(2, 'No
such file or directory')". In November the same loss also showed with a
power-cut model that uses no shutdown ioctl ("dmsetup suspend
--noflush"): 4 links with no target in 848 cuts, on 7.0.14; that was
not repeated on these kernels.

fsck.f2fs: two links left with no target were kept and checked with
fsck.f2fs 1.16.0 (by a second script, not attached): a 38-byte target
left with size 0 and a 4000-byte target left with size 4000. For both,
"fsck.f2fs --dry-run -f" and "fsck.f2fs -f -y" report every [FSCK]
check as "[Ok..]" and exit 0, and the link is still unreadable after the
repair run. The
reproducer's own final dry run prints no repair line with 38-byte
targets; with 4000-byte targets it proposes several in every run, on
both kernels: "[FIX] ... Symlink: recover 0x.. with i_size=4096". What
those repairs do to the links was not checked.

Fix: the reply to this message, "[PATCH] f2fs: don't checkpoint a new
symlink without its inline target". It writes a target that fits inline
(encrypted ones included) straight into the inode's inline data before
f2fs_unlock_op(), so that a checkpoint commits the entry and the target
together. Its notes list the tests.

Not fixed, and not done:
- Targets longer than the inline area (3489 to 4095 bytes on a default
  image) keep the window (the 4000-byte rows above), and so, by the same
  code, does every target on a noinline_data mount (not measured). Their
  data block is written by writeback, which may call f2fs_balance_fs()
  and through it a checkpoint, so it cannot run under f2fs_lock_op().
  Closing it would take writing the block directly and synchronously
  under the lock, not through writeback, as f2fs_convert_inline_folio()
  does, or creating the inode as an orphan first, as O_TMPFILE does, and
  linking it once its data is written. Both are larger changes. I lean
  to the first: f2fs_convert_inline_folio() already writes a block under
  f2fs_lock_op() and waits for it, and ext4_symlink() fills a long
  target's block in the same journal handle as the entry. It has not
  been tried here. Would you take that, or do you prefer the orphan
  route?
- No power cut on real hardware; no xfstests run; x86_64 only; no fault
  injection on the new error path; no backport to kernels before 7.4,
  which the patch's "Cc: stable" tag says it needs.
- lore.kernel.org was not searched for an earlier report: its bot check
  stopped the assistant's client. Patchwork's f2fs project shows only
  error-path work on f2fs_symlink(), such as "[PATCH v3] f2fs: log a
  failed symlink rollback", which this patch applies with, before or
  after.

Kind of bug: a regular bug, not a vulnerability, going by
Documentation/process/threat-model.rst. It needs a power cut, a device
that stops taking writes, or root's shutdown ioctl, and it gives no one
a capability or data they did not have: what is lost is the creator's
own new link.

How this was made: the problem was first met by the power-loss tests of
a backup tool, run by an AI coding assistant. The assistant was asked to
find why those tests saw links with no target on f2fs, then to reproduce
the bug, fix it, test the fix and report it as
Documentation/process/coding-assistants.rst asks. The analysis, the
reproducer, the fix, its tests and this text were done by Claude Opus
5.5 in Claude Code. I reviewed them before sending.

---- f2fs-symlink-repro.py ----
#!/usr/bin/env python3
'''
f2fs: a checkpoint inside symlink(2) keeps a link with no target.

One thread loops symlink(), one loops syncfs(), and the filesystem is stopped
with F2FS_IOC_SHUTDOWN (F2FS_GOING_DOWN_NOSYNC, "f2fs_io shutdown 2"), as at a
power cut. After mounting again, a link whose readlink() is not what was
written is a hit; every link found there is counted, to show that the cuts
caught links a checkpoint had committed. Everything happens on a loop image
this script makes; at the end the image is checked with "fsck.f2fs --dry-run".

Run as root, in a mount namespace of its own, on a folder with room for a
256 MiB image (tmpfs is fine):
    unshare -m --propagation private python3 f2fs-symlink-repro.py DIR
and, after DIR, up to two more arguments: SECONDS (default 60) and then
TARGET_LENGTH (default 38, an inline target; a length past the inode's inline
space, e.g. 4000, takes the data block route).
Needs mkfs.f2fs, fsck.f2fs, f2fs_io and losetup.
'''
import ctypes, os, shutil, subprocess, sys, tempfile, threading, time

libc = ctypes.CDLL(None, use_errno=True)

def run(*command):
    return subprocess.run(command, check=True, stdout=subprocess.PIPE,
                          text=True).stdout.strip()

def mounted_from(mount_point):
    # the device mounted at mount_point, by this process's own mount table
    with open('/proc/self/mountinfo') as table:
        for line in table:
            fields = line.split()
            if fields[4] == mount_point:
                return fields[fields.index('-') + 2]
    return None

def main():
    folder = sys.argv[1]
    seconds = float(sys.argv[2]) if len(sys.argv) > 2 else 60
    length = int(sys.argv[3]) if len(sys.argv) > 3 else 38
    text = '../some-folder-name/some-file-name.txt'
    text = (text * (length // len(text) + 1))[:length]
    print(f'kernel {os.uname().release}, target length {length}, '
          f'{seconds:g} s', flush=True)
    work = tempfile.mkdtemp(prefix='f2fs-symlink-', dir=folder)
    image, mount_point = (os.path.join(work, 'image'),
                          os.path.join(work, 'mnt'))
    os.mkdir(mount_point)
    with open(image, 'wb') as f:
        f.truncate(256 << 20)
    run('mkfs.f2fs', '-q', '-f', image)
    device = None
    for attempt in range(6):
        try:
            device = run('losetup', '-f', '--show', image)
            break
        except subprocess.CalledProcessError:
            time.sleep(0.2 * (attempt + 1))
    cuts = found = hits = 0
    try:
        run('mount', '-t', 'f2fs', device, mount_point)
        end = time.time() + seconds
        while time.time() < end:
            # stop only ever the image made here
            assert mounted_from(mount_point) == device
            cuts += 1
            links = os.path.join(mount_point, f'd{cuts}')
            os.mkdir(links)
            done = threading.Event()
            fd = os.open(mount_point, os.O_RDONLY)
            def checkpoints():
                while not done.is_set():
                    libc.syncfs(fd)
            hammer = threading.Thread(target=checkpoints)
            hammer.start()
            stopper = threading.Thread(
                target=run, args=('f2fs_io', 'shutdown', '2', mount_point))
            stopper.start()
            made = 0
            try:
                while True:
                    os.symlink(text, os.path.join(links, f'e{made}'))
                    made += 1
            except OSError:
                pass
            stopper.join()
            done.set()
            hammer.join()
            os.close(fd)
            run('umount', mount_point)
            run('mount', '-t', 'f2fs', device, mount_point)
            if os.path.isdir(links):
                for name in os.listdir(links):
                    found += 1
                    path = os.path.join(links, name)
                    try:
                        got = os.readlink(path)
                    except OSError as e:
                        got = repr(e)
                    if got != text:
                        hits += 1
                        shown = (got if len(got) <= 60 else
                                 f'{got[:40]}... ({len(got)} bytes)')
                        print(f'cut {cuts}: {name}: '
                              f'size {os.lstat(path).st_size}, '
                              f'readlink: {shown}', flush=True)
                shutil.rmtree(links, ignore_errors=True)
        run('umount', mount_point)
        fsck = subprocess.run(['fsck.f2fs', '--dry-run', '-f', device],
                              stdout=subprocess.PIPE,
                              stderr=subprocess.STDOUT, text=True)
        print(f'fsck.f2fs --dry-run -f: exit {fsck.returncode}; ' +
              ' | '.join(line.strip() for line in fsck.stdout.splitlines()
                         if 'Fail' in line or 'Done' in line
                         or '[FIX]' in line
                         or 'error' in line.lower())[:600],
              flush=True)
    finally:
        if mounted_from(mount_point) == device:
            run('umount', mount_point)
        if device:
            run('losetup', '-d', device)
        shutil.rmtree(work, ignore_errors=True)
    print(f'{cuts} cuts, {found} links found after the cuts, '
          f'{hits} links with no target')

main()
